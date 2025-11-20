Pod::Spec.new do |s|
  s.name         = "NickyLogger"
  s.version      = "1.0.0"
  s.summary      = "A iOS log tool"
  s.description  = <<-DESC
                    A iOS logg tool
                   DESC
  s.homepage     = "https://github.com/nicky2k8/nickylogger"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "NickyTsui" => "nickytsui@foxmail.com" }
  s.social_media_url   = "http://nickytsui.info"
  s.platform     = :ios, "11.0"
  s.swift_version = "4.2"
  s.source       = { :git => "https://github.com/nicky2k8/nickylogger.git", :tag => s.version.to_s }
  s.source_files = "NickyLogger/**/*.{swift,h,m}"
  s.public_header_files = 'NickyLogger/**/*.{h}'
  s.resources    = "NickyLogger/**/*.{xib,ttf}"
end
