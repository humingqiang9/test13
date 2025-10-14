import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format a date string or Date object.
 * Usage: value | randomDatePipe:format
 * Example: {{ today | randomDatePipe:'yyyy-MM-dd' }}
 */
@Pipe({
  name: 'randomDatePipe'
})
export class RandomDatePipe implements PipeTransform {
  transform(value: string | Date | null, format: string = 'yyyy-MM-dd'): string {
    if (!value) {
      return '';
    }

    const date = new Date(value);
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // A simple formatter for demonstration. A real one would handle more cases.
    const options: Intl.DateTimeFormatOptions = {};
    if (format.includes('yyyy')) {
      options.year = 'numeric';
    }
    if (format.includes('MM')) {
      options.month = '2-digit';
    }
    if (format.includes('dd')) {
      options.day = '2-digit';
    }
    if (format.includes('HH')) {
      options.hour = '2-digit';
      options.hour12 = false;
    }
    if (format.includes('mm')) {
      options.minute = '2-digit';
    }
    if (format.includes('ss')) {
      options.second = '2-digit';
    }

    return date.toLocaleString('en-US', options);
  }
}