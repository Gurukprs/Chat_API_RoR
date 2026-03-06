class Api::MessagesController < ApplicationController
  def index
    conversation = Conversation.find(params[:conversation_id])
    render json: conversation.messages
  end

  def create
    conversation = Conversation.find(params[:conversation_id])

    message = conversation.messages.create(
      body: params[:body],
      user_id: params[:user_id]
    )

    render json: message
  end
  
end
