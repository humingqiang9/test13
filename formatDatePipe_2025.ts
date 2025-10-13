import { Pipe, PipeTransform } from '@angular/core';

/**
 * A pipe to format a date using the standard JavaScript `Date.prototype.toLocaleDateString` method.
 * It accepts an optional locale string and an optional options object for formatting.
 * Example usage in a template:
 * {{ someDate | formatDate:'en-US':'long' }}
 * {{ someDate | formatDate:'de-DE' }}
 */
@Pipe({
  name: 'formatDate'
})
export class FormatDatePipe implements PipeTransform {
  /**
   * Transforms a date value into a localized string.
   * @param value The input date. Can be a Date object, a timestamp number, or an ISO string.
   * @param locale The BCP 47 language tag for the locale (e.g., 'en-US', 'fr-FR'). Defaults to 'en-US'.
   * @param options Optional object with formatting options (e.g., { dateStyle: 'long' }).
   *                If provided, this overrides the `dateStyle` argument.
   * @returns A string representation of the date according to the specified locale and options.
   */
  transform(value: Date | string | number, locale: string = 'en-US', dateStyle: 'long' | 'short' | 'full' | 'medium' = 'long', options?: Intl.DateTimeFormatOptions): string {
    if (!value) {
      return '';
    }

    // Create a new Date object from the input value.
    // The Date constructor can handle Date objects, ISO strings, and timestamps.
    const date = new Date(value);

    // Check if the date is valid.
    if (isNaN(date.getTime())) {
      console.error(`FormatDatePipe: Invalid date value received: ${value}`);
      return '';
    }

    // If options are provided, use them. Otherwise, create options based on the dateStyle argument.
    const formatOptions = options || { dateStyle };

    // Format the date using the specified locale and options.
    try {
      return date.toLocaleDateString(locale, formatOptions);
    } catch (e) {
      console.error(`FormatDatePipe: Error formatting date with locale '${locale}' and options:`, formatOptions, e);
      // Fallback to a simple date string if formatting fails.
      return date.toString();
    }
  }
}
