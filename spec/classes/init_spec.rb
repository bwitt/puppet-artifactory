# frozen_string_literal: true

require 'spec_helper'

describe 'artifactory' do
  context 'supported operating systems' do
    on_supported_os.each do |os, facts|
      context "on #{os}" do
        let(:facts) { facts }

        it { is_expected.to compile.with_all_deps }

        case facts[:os]['family']
        when 'RedHat'
          it { is_expected.to contain_yumrepo('Artifactory').with_baseurl('https://releases.jfrog.io/artifactory/artifactory-rpms/') }
        when 'Debian'
          it do
            is_expected.to contain_apt__source('artifactory').with(
              location: 'https://releases.jfrog.io/artifactory/artifactory-debs',
              release: facts[:os]['distro']['codename'],
            )
          end

          it { is_expected.to contain_class('apt::update').that_comes_before('Class[artifactory::install]') }
        end
      end
    end
  end
end
