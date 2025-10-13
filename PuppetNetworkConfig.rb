# Класс Puppet для настройки сети
class NetworkConfig
  # Атрибуты для хранения конфигурации сети
  attr_accessor :ip_address, :netmask, :gateway, :dns_servers

  # Конструктор класса
  def initialize(ip_address = nil, netmask = nil, gateway = nil, dns_servers = [])
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
    @dns_servers = dns_servers
  end

  # Метод для вывода текущей конфигурации
  def show_config
    puts "Текущая конфигурация сети:"
    puts "IP Address: #{@ip_address}"
    puts "Netmask: #{@netmask}"
    puts "Gateway: #{@gateway}"
    puts "DNS Servers: #{@dns_servers.join(', ')}"
  end

  # Метод для валидации IP-адреса (упрощённая проверка)
  def valid_ip?(ip)
    # Проверка на соответствие формату IPv4 (без учёта допустимых диапазонов)
    ip.match?(/\A(\d{1,3}\.){3}\d{1,3}\z/) && ip.split('.').all? { |octet| octet.to_i <= 255 }
  end

  # Метод для применения конфигурации (заглушка)
  def apply_config
    if !valid_ip?(@ip_address) || !valid_ip?(@netmask) || !valid_ip?(@gateway) || @dns_servers.any? { |dns| !valid_ip?(dns) }
      puts "Ошибка: Неверный формат IP-адреса."
      return false
    end

    puts "Применение конфигурации сети..."
    # Здесь будет логика для фактического изменения настроек сети (например, через системные вызовы)
    # Для примера, просто выведем сообщение
    system_command = "echo 'Configuring network: IP=#{@ip_address}, Netmask=#{@netmask}, Gateway=#{@gateway}, DNS=#{@dns_servers.join(',')}'"
    system(system_command)
    puts "Конфигурация сети применена."
    true
  rescue => e
    puts "Произошла ошибка при применении конфигурации: #{e.message}"
    false
  end
end

# Пример использования класса
if __FILE__ == $0
  # Создание экземпляра класса с начальной конфигурацией
  network = NetworkConfig.new("192.168.1.100", "255.255.255.0", "192.168.1.1", ["8.8.8.8", "8.8.4.4"])

  # Вывод текущей конфигурации
  network.show_config

  # Применение конфигурации
  network.apply_config
end