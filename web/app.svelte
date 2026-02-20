<script>
  let orders = [];
</script>

<div class="app">
  <h1>Orders</h1>
  {#each orders as order (order.id)}
    <div>{order.id}: {order.status}</div>
  {/each}
</div>

<style>
  .app { padding: 20px; }
</style>
