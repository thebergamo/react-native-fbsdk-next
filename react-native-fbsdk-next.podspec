require 'json'
package = JSON.parse(File.read(File.join(__dir__, './', 'package.json')))

FBSDKVersion = "18.0"

Pod::Spec.new do |s|
  s.name          = package['name']
  s.version       = package['version']
  s.summary       = package['description']
  s.requires_arc  = true
  s.author        = { 'thebergamo' => 'marcos@thedon.com.br' }
  s.license       = package['license']
  s.homepage      = package['homepage']
  s.source        = { :git => 'https://github.com/thebergamo/react-native-fbsdk-next.git', :tag => "v#{package['version']}" }
  s.platforms     = { :ios => "12.0", :tvos => "12.0" }
  if respond_to?(:install_modules_dependencies, true)
    install_modules_dependencies(s)
  else
    s.dependency 'React-Core'
  end
  s.cocoapods_version   = '>= 1.12.0'

  s.subspec 'Core' do |ss|
    ss.dependency     'FBSDKCoreKit', "~> #{FBSDKVersion}"
    ss.source_files = 'ios/RCTFBSDK/core/*.{h,m}'
  end

  s.subspec 'Login' do |ss|
    ss.dependency     'FBSDKLoginKit', "~> #{FBSDKVersion}"
    ss.source_files = 'ios/RCTFBSDK/login/*.{h,m}'
  end

  s.subspec 'Share' do |ss|
    ss.dependency     'FBSDKShareKit', "~> #{FBSDKVersion}"
    ss.dependency     'FBSDKGamingServicesKit', "~> #{FBSDKVersion}"
    ss.source_files = 'ios/RCTFBSDK/share/*.{h,m}'
  end
end
