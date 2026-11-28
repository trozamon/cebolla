require 'rails_helper'

RSpec.describe 'task creation', type: :system, login_as: :user, js: true do
  context 'ad hoc' do
    let!(:project) { create(:project) }
    let!(:task) { create(:task, project: project) }

    scenario 'update a task' do
      visit task_path(task)

      click_on 'Edit'

      fill_in 'Subject', with: 'Add invoice model'

      expect do
        click_on 'Save Task'
        expect(page).to have_content(/updated task/i)
      end.to change(Task, :count).by 0

      t = Task.last!
      expect(t.subject).to eq 'Add invoice model'
    end

    scenario 'delete a task' do
      visit task_path(task)

      click_on 'Edit'

      check 'Delete this task'

      expect do
        click_on 'Save Task'
        expect(page).to have_content(/deleted task/i)
      end.to change(Task, :count).by(-1)

      expect(Task.where(id: task.id).count).to eq 0
    end
  end
end
