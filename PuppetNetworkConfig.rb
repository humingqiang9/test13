# Класс Puppet для настройки сети
class NetworkConfig
  # Инициализирует объект NetworkConfig с параметрами интерфейса
  def initialize(interface_name, ip_address, netmask, gateway = nil)
    @interface_name = interface_name
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
  end

  # Генерирует строку конфигурации для интерфейса (упрощённый пример)
  def generate_config
    config = "interface #{@interface_name}\n"
    config += "  inet static\n"
    config += "  address #{@ip_address}\n"
    config += "  netmask #{@netmask}\n"
    config += "  gateway #{@gateway}\n" if @gateway
    config
  end

  # Сохраняет сгенерированную конфигурацию в файл
  def save_config(filename)
    File.write(filename, generate_config)
    puts "Конфигурация сети сохранена в #{filename}"
  end
end

# Пример использования
# config = NetworkConfig.new('eth0', '192.168.1.100', '255.255.255.0', '192.168.1.1')
# config.save_config('eth0.cfg')