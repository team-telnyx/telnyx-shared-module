Pod::Spec.new do |s|
  s.name = 'TelnyxSharedModule'
  s.version = '0.2.12'
  s.summary = 'Shared capabilities for Telnyx mobile SDKs.'
  s.homepage = 'https://github.com/team-telnyx/telnyx-shared-module'
  s.author = { 'Telnyx LLC' => 'cocoapods+official@telnyx.com' }
  s.license = { :type => 'Proprietary', :text => 'Copyright Telnyx LLC. All rights reserved.' }
  s.source = { :http => 'https://github.com/team-telnyx/telnyx-shared-module/releases/download/0.2.12/TelnyxSharedModule-0.2.12.xcframework.zip', :sha256 => 'aecefb2daf537c18ce7687a026e9e42fd4b61efc1c6721461007821c65266bb7' }
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'TelnyxSharedModule.xcframework'
  s.static_framework = true
  s.libraries = 'c++'
end
