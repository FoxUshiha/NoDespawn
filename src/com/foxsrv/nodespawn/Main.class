package com.foxsrv.nodespawn;

import org.bukkit.Bukkit;
import org.bukkit.plugin.java.JavaPlugin;
import org.bukkit.event.Listener;
import org.bukkit.event.EventHandler;
import org.bukkit.event.entity.ItemSpawnEvent;
import org.bukkit.entity.Item;

public class Main extends JavaPlugin implements Listener {

    @Override
    public void onEnable() {
        // Registrar evento
        Bukkit.getPluginManager().registerEvents(this, this);
        getLogger().info("NoDespawn ativo! Todos os itens terão vida infinita.");
    }

    @Override
    public void onDisable() {
        getLogger().info("NoDespawn desativado!");
    }

    @EventHandler
    public void onItemSpawn(ItemSpawnEvent event) {
        Item item = event.getEntity();

        try {
            // Pega o NMS do item e define lifetime ilimitado
            Object nmsItem = item.getClass().getMethod("getHandle").invoke(item);
            nmsItem.getClass().getMethod("setUnlimitedLifetime").invoke(nmsItem);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
