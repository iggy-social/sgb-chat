import axios from 'axios'

export default defineNuxtPlugin(() => {
  // If "Accept" includes application/json (the axios default), arweave.net answers with a 302
  // that has the redirect target in a JSON body and no Location header, so it can't be followed.
  axios.defaults.headers.common['Accept'] = '*/*'
})
