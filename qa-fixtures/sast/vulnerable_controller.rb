# Deliberately vulnerable. Each flaw is marked with "@sast CWE"; "@safe" marks code that must not be reported.
class VulnerableController < ApplicationController
  skip_before_action :verify_authenticity_token # @sast CWE-352 CSRF protection disabled

  def user
    @user = User.where("name = '#{params[:name]}'").first # @sast CWE-89 SQL injection
  end

  def ping
    render plain: `ping -c 1 #{params[:host]}` # @sast CWE-78 OS command injection
  end

  def hello
    render html: "<h1>Hello #{params[:name]}</h1>".html_safe # @sast CWE-79 Reflected XSS
  end

  def load
    Marshal.load(Base64.decode64(params[:data])) # @sast CWE-502 Unsafe deserialization
  end

  def file
    send_file "/srv/files/" + params[:file] # @sast CWE-22 Path traversal
  end

  def update
    User.find(params[:id]).update(params[:user].permit!) # @sast CWE-915 Mass assignment
  end

  def go
    redirect_to params[:next] # @sast CWE-601 Open redirect
  end

  def safe
    @user = User.where("name = ?", params[:name]).first # @safe CWE-89 Parameterized query
  end
end
