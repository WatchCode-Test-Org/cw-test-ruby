# AI usage planted on purpose: see expected-findings.json. Nothing here runs.
require "anthropic"
require "net/http"
require "openai"

# We compared gpt-4-turbo last year and dropped it (a comment is not usage).
PRINTER_MODEL = "LaserJet-4000"

def chat
  client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])
  client.chat(parameters: { model: "gpt-4o-mini", messages: [{ role: "user", content: "hello" }] })
  client.embeddings(parameters: { model: "text-embedding-3-small", input: "hello" })
end

def claude
  Anthropic::Client.new.messages.create(model: "claude-sonnet-4-5", max_tokens: 256, messages: [])
end

def local_model
  Net::HTTP.post(URI("http://localhost:11434/api/chat"), { model: "llama3.1:8b", messages: [] }.to_json)
end

def direct
  Net::HTTP.get(URI("https://api.mistral.ai/v1/chat/completions"))
end
