import { Pipe, PipeTransform } from '@angular/core';

/*
 * 示例：
 *   {{ today | formatDate }}
 *   输出: Today is 06/15/2023
*/
@Pipe({ name: 'formatDate' })
export class FormatDatePipe implements PipeTransform {
  transform(value: Date): string {
    const month = (value.getMonth() + 1).toString().padStart(2, '0');
    const day = value.getDate().toString().padStart(2, '0');
    const year = value.getFullYear();
    return `Today is ${month}/${day}/${year}`;
  }
}