require 'rails_helper'

RSpec.describe Page, type: :model do
  let(:page) { build(:page) }
  subject { build(:page) }

  describe 'validations' do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to be_valid }
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_uniqueness_of(:title) }
    it { is_expected.to validate_presence_of(:content) }
  end
end
