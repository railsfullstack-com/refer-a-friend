class AddReferralFields < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :referral_code, :string

    create_table :invitations do |t|
      t.references :user, foreign_key: true
      t.string :email, null: false
      t.string :status, default: "pending"
      t.timestamps
    end
  end
end
