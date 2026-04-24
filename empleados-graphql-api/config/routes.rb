Rails.application.routes.draw do
  post '/graphql', to: 'graphql#execute'
  get  '/graphiql', to: redirect('/graphiql.html')
end
