Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.14'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.14/TelnyxSharedModule-0.2.14.xcframework.zip', :sha256 => '6308e44a1d987ee01edd777ce3cd3b479e6b14c411dd3c47368b8c969ae3c27d' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
