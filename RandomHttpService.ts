import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

// Интерфейс для демонстрации
interface DataItem {
  id: number;
  title: string;
  body: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {

  private apiUrl = 'https://jsonplaceholder.typicode.com/posts'; // Пример API

  constructor(private http: HttpClient) { }

  // Метод для получения данных
  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl);
  }

  // Метод для получения одного элемента
  getItem(id: number): Observable<DataItem> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get<DataItem>(url);
  }

  // Метод для добавления данных (пример)
  postData(item: Omit<DataItem, 'id'>): Observable<DataItem> {
    return this.http.post<DataItem>(this.apiUrl, item);
  }

  // Метод для обновления данных (пример)
  putItem(item: DataItem): Observable<DataItem> {
    const url = `${this.apiUrl}/${item.id}`;
    return this.http.put<DataItem>(url, item);
  }

  // Метод для удаления данных (пример)
  deleteItem(id: number): Observable<unknown> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.delete(url);
  }
}