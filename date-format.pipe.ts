import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number, format: string = 'YYYY-MM-DD'): string {
    if (!value) {
      return '';
    }

    let date: Date;

    // 处理不同类型的输入
    if (value instanceof Date) {
      date = value;
    } else if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设是时间戳
      date = new Date(value);
    } else {
      return '';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return '';
    }

    // 解析格式字符串并替换为实际日期值
    let formattedDate = format;
    
    // 年
    const year = date.getFullYear();
    formattedDate = formattedDate.replace(/YYYY/g, year.toString());
    formattedDate = formattedDate.replace(/YY/g, year.toString().slice(-2));
    
    // 月 (月份在JavaScript中是从0开始的，所以需要+1)
    const month = date.getMonth() + 1;
    formattedDate = formattedDate.replace(/MM/g, month.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/M/g, month.toString());
    
    // 日
    const day = date.getDate();
    formattedDate = formattedDate.replace(/DD/g, day.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/D/g, day.toString());
    
    // 小时
    const hours = date.getHours();
    formattedDate = formattedDate.replace(/HH/g, hours.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/H/g, hours.toString());
    
    // 分钟
    const minutes = date.getMinutes();
    formattedDate = formattedDate.replace(/mm/g, minutes.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/m/g, minutes.toString());
    
    // 秒
    const seconds = date.getSeconds();
    formattedDate = formattedDate.replace(/ss/g, seconds.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace(/s/g, seconds.toString());

    return formattedDate;
  }
}