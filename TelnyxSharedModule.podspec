Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.4'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.4/TelnyxSharedModule-0.2.4.xcframework.zip', :sha256 => '91790ffb4912f3bbeaf3e95134b41c82b00b09f01f05d1395541ae1b08e1e866' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
