// Тестовая плата для D-триггера
module tb_dff();

    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;

    // Инстанцирование тестируемого модуля (D-триггер)
    dff uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q)
    );

    // Генерация тактового сигнала (период 10 единиц)
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // изменение значения каждые 5 единиц времени
    end

    // Инициализация и генерация тестовых векторов
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        #10; // Ждем 10 единиц времени

        // Сброс в 0
        @(posedge clk);
        $display("Time: %0t, Reset=1, D=%b, Q=%b", $time, d, q);

        // Снятие сигнала сброса
        reset = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Тестирование входа D
        d = 1;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        d = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        d = 1;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Повторный сброс
        reset = 1;
        @(posedge clk);
        $display("Time: %0t, Reset=1, D=%b, Q=%b", $time, d, q);

        // Снятие сигнала сброса
        reset = 0;
        @(posedge clk);
        $display("Time: %0t, Reset=0, D=%b, Q=%b", $time, d, q);

        // Завершение симуляции
        #20;
        $finish;
    end

endmodule

// Простой D-триггер для тестирования (заглушка)
module dff(
    input clk,
    input reset,
    input d,
    output reg q
);

    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule