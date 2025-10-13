import queue
import threading
import time


class Crystal:
    """
    Класс Crystal для управления очередью.
    """

    def __init__(self):
        """
        Инициализирует внутреннюю очередь и флаг остановки.
        """
        self._queue = queue.Queue()
        self._stop_event = threading.Event()

    def add_task(self, item):
        """
        Добавляет элемент в очередь.

        :param item: Элемент для добавления.
        """
        self._queue.put(item)
        print(f"Задача '{item}' добавлена в очередь.")

    def get_task(self):
        """
        Получает элемент из очереди. Блокирует выполнение, если очередь пуста.

        :return: Элемент из очереди.
        """
        return self._queue.get()

    def has_tasks(self):
        """
        Проверяет, есть ли задачи в очереди.

        :return: True, если очередь не пуста, иначе False.
        """
        return not self._queue.empty()

    def task_count(self):
        """
        Возвращает количество задач в очереди.

        :return: Количество задач.
        """
        return self._queue.qsize()

    def process_tasks(self, worker_func):
        """
        Запускает обработку задач в очереди в отдельном потоке.

        :param worker_func: Функция, которая будет обрабатывать элементы очереди.
                            Функция должна принимать один аргумент.
        """
        def _worker():
            while not self._stop_event.is_set():
                try:
                    # Пытаемся получить задачу с таймаутом, чтобы проверить stop_event
                    task = self._queue.get(timeout=1)
                except queue.Empty:
                    # Если очередь пуста, продолжаем цикл и проверяем stop_event
                    continue
                else:
                    # Если задача получена, обрабатываем её
                    print(f"Обработка задачи: {task}")
                    worker_func(task)
                    self._queue.task_done()

        # Создаем и запускаем поток обработки
        self._worker_thread = threading.Thread(target=_worker)
        self._worker_thread.start()

    def stop_processing(self):
        """
        Останавливает обработку задач.
        """
        self._stop_event.set()

    def wait_for_completion(self):
        """
        Ждет завершения обработки всех задач в очереди.
        """
        self._queue.join()


# Пример использования
if __name__ == "__main__":
    # Создаем экземпляр Crystal
    crystal = Crystal()

    # Пример функции для обработки задач
    def example_worker(task):
        print(f"Работник получил задачу: {task}")
        # Симуляция работы
        time.sleep(1)
        print(f"Задача '{task}' завершена.")


    # Добавляем задачи
    crystal.add_task("Задача 1")
    crystal.add_task("Задача 2")
    crystal.add_task("Задача 3")

    # Запускаем обработку задач
    crystal.process_tasks(example_worker)

    # Ждем немного, чтобы дать задачам обработаться
    time.sleep(5)

    # Останавливаем обработку (опционально, в этом примере не требуется, так как все задачи обработаны)
    # crystal.stop_processing()

    # Ждем завершения всех задач
    crystal.wait_for_completion()
    print("Все задачи завершены.")