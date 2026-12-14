Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264921;
	b=pcDWhvcMoDhU/Oer73Tyb1Jd48YhnDrTptcO7v9CmNNqq+oYC3oPcpIjSEtY0RqM7fkm
	 oDE1qpgG9oAFc0WqZUY5+A0T7g1Hr5tqxZWrCy25njTfj1eqYl6rG5X/mlw2ehHboig0o
	 dFCzg+sKzh2WsgJWWfB9xJ5oeVdCbbcl0g31FkybYplszszuCs0qHra+vlUZOhbk0Ldkg
	 yl70SNRyvUEQ8vAnihGddjkJgKgX97dzIKSc58cZGF5mbGm55aBuVGCLV3oxO3VpTPZeZ
	 N4nW+ETEFLAjhMMPpt8g8X/nZV6Er7VIB1fZLwzY8BwhZvC3fh/VmIv8HeJc3FtVthg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2nJon5Yxw8Vyfp7Ne9ldhGPJA38pEqIerZbx9W6KoJk=;
	b=dFGvbXNFLCX8xFNJsG4DsovvsiK1oz+dOJbbTodawJpw5qm0aTk0MsU+oiXGOQFVnChC
	 FgQThZX72N/EISt2V3ZI4lT8QEdTJ3qQp9UW7gAUyCBLoYlLZga+yax6eMxsXtyAKTmee
	 bZpvFpnJzFtZErhcMzt/+M6+IC3xiUlZSC8c4G1m5e69NjMFcoityaSfhmP1uq1+WVEbZ
	 LsphotSdrdgvJbAAQVEjLZ34fgSJ5o7zrUeiA8Ppb+TiNdUdMcLtOQrSmWoL7eQmJu13X
	 j09rNG7s1u9iyu3iPQK7j36pJvJKltaGVEAWWmURnZo5Z/KVvrXc8WOswcQ4JFrkqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kwy9AM/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7C5606A33F;
	Mon, 14 Dec 2026 16:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwy9AM/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40A971F00936;
	Mon, 14 Dec 2026 16:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264920;
	bh=2nJon5Yxw8Vyfp7Ne9ldhGPJA38pEqIerZbx9W6KoJk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kwy9AM/1ylYWHPiwMLLdUcDYHwOVJMaTVk+dgIrsaGL+yr7OZkBNuWMjdmv+vKSX5
	 KeQ3T3NoOop9OH7Qk2wG15eDtS1iQlB/7d3TtPi5ZjWM3+cCPfnDtnBSlesJgZN35w
	 pr4+zq85yHtgw7h2FbvOtkUfBHH7Ne+Y2bSRqDANxc7fQLsGbjpCYvl9uY5vGEv3ww
	 /XCI/0NGm/PshzPaf/oPap/g8KtvTcsGbx9CqnslL91nSpWg5wDfLmifOUP/QI/ox6
	 LlN9PfKpfxr3D4+dqe5RlBtJvFQlkaBg5NMdJuvwjo444r4IaEWYJdTfKI775KsMRp
	 WV3cogHqBayFg==
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from
 runtime suspend
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, sriram.yagnaraman@ericsson.com,
 kurt@linutronix.de, maciej.fijalkowski@intel.com, hkallweit1@gmail.com,
 joe@dama.to, rafael@kernel.org, sven.auhagen@voleatech.de,
 netdev@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 16:15:18 +0000
Message-ID: <179726491883.3136.7682180599729390562@kernel.org>
In-Reply-To: <20261210153450.1913294-4-antonio@mandelbit.com>
References: <20261210153450.1913294-4-antonio@mandelbit.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] igb_rtnl_resume_task() is the only place that sets the stack's
  real queue counts after a runtime resume.
- [Medium] igb: runtime resume still triggers ASSERT_RTNL() in
  igb_write_rss_key()
- [Low] On runtime resume, __igb_open(netdev, true, false) now brings the
  hardware fully up for the new adapter->num_rx_queues/num_tx_queues.

--

igb: fix RTNL assertions when resuming from runtime suspend

On runtime resume, RTNL isn't held. This patch moves the real queue count
update and the NAPI queue linking out of __igb_open() into a new work
item, igb_rtnl_resume_task(). It also makes igb_xmit_frame() drop packets
whose queue_mapping is beyond adapter->num_tx_queues, instead of folding
them onto a ring with a modulo.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 2fb9615d3bab3..739926cf4847d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4125,10 +4128,44 @@ static int igb_sw_init(struct igb_adapter *adapter)

[ ... ]

> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +
> +	rtnl_lock();
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	if (!test_bit(__IGB_DOWN, &adapter->state) &&
> +	    netif_running(adapter->netdev)) {

[Severity: Medium]
Can the queue count update be lost if __IGB_DOWN is set when this work
runs?

After a runtime resume, this work item is now the only place that updates
real_num_tx_queues and real_num_rx_queues. Nothing schedules it again if
this check fails.

The PCI error recovery path sets __IGB_DOWN and releases RTNL while the bit
is still set:

igb_io_error_detected()
    rtnl_lock();
    if (netif_running(netdev))
        igb_down(adapter);
    rtnl_unlock();

Consider this sequence:

- A runtime resume falls back from MSI-X to MSI. adapter->num_tx_queues
  goes from N to 1, dev->real_num_tx_queues stays N, and __igb_resume()
  schedules rtnl_resume_task.
- An AER error arrives, and igb_io_error_detected() runs igb_down() before
  the work gets RTNL.
- The work takes RTNL. pm_runtime_get_sync() returns at once because the
  device is RPM_ACTIVE. The work sees __IGB_DOWN and returns without
  calling netif_set_real_num_queues().
- igb_io_resume() brings the device back with igb_up(), which starts all
  tx queues but doesn't update the real queue counts.

After that, wouldn't the new check in igb_xmit_frame() drop every packet
the stack hashes onto queues 1..N-1?

    if (unlikely(skb->queue_mapping >= adapter->num_tx_queues)) {
        dev_kfree_skb_any(skb);
        dev_core_stats_tx_dropped_inc(netdev);
        return NETDEV_TX_OK;
    }

Before this patch, __igb_open() set the counts directly on runtime resume.
igb_tx_queue_mapping() also folded out of range indexes with a modulo.

With the link up, igb_runtime_idle() won't suspend the device again. The
drops would then last until the interface is closed and reopened.

> +		if (netif_set_real_num_queues(adapter->netdev,
> +					      adapter->num_tx_queues,
> +					      adapter->num_rx_queues))
> +			netdev_err(adapter->netdev,
> +				   "error setting real queue count\n");
> +		igb_link_queue_napis(adapter);

[Severity: Low]
What state is the device left in if this netif_set_real_num_queues() call
fails?

On runtime resume, __igb_open(netdev, true, false) has already programmed
RSS/MRQC and the rings through igb_configure(). That setup uses the new
adapter->num_rx_queues and num_tx_queues. Here the failure is only logged,
the NAPIs are linked anyway, and nothing retries the update.

netif_set_real_num_queues() can only fail when the counts go up. That
happens, for example, when an earlier open or resume fell back to MSI with
1 queue and this runtime resume gets MSI-X with N queues. Creating the new
queue kobjects can then return -ENOMEM.

Before this patch, the same failure on runtime resume took the
err_set_queues path in __igb_open() and failed the resume. Now the
hardware spreads rx across N rings, but the stack keeps real_num_rx_queues
and real_num_tx_queues at 1.

Rx packets on rings >= 1 then carry a queue index with no per-queue RPS
state. Tx rings 1..N-1 stay unused until the next RTNL-held open or
channel change.

Should this failure be handled or retried, rather than only logged?

> +	}
> +	pm_runtime_put(&adapter->pdev->dev);
> +	rtnl_unlock();
> +}

[ ... ]

> @@ -9653,8 +9697,11 @@ static int __igb_resume(struct device *dev, bool rpm)
>  
>  	if (!rpm)
>  		rtnl_lock();
> -	if (!err && netif_running(netdev))
> -		err = __igb_open(netdev, true);
> +	if (!err && netif_running(netdev)) {
> +		err = __igb_open(netdev, true, !rpm);
> +		if (!err && rpm)
> +			schedule_work(&adapter->rtnl_resume_task);
> +	}
>  
>  	if (!err)
>  		netif_device_attach(netdev);

[Severity: Medium]
Does runtime resume still hit an RTNL assertion here?

With rpm set, __igb_resume() skips rtnl_lock() and calls
__igb_open(netdev, true, false). The new rtnl_held argument guards
netif_set_real_num_queues() and igb_set_queue_napi(), but before those
__igb_open() still calls igb_configure() unconditionally:

__igb_open()
    igb_configure()
        igb_setup_mrqc()
            igb_write_rss_key()
                ASSERT_RTNL();

igb_write_rss_key() in igb_ethtool.c asserts RTNL on every call. The
first runtime resume of a running interface, for example a PME wakeup
when the link comes back, still prints "RTNL: assertion failed" with a
WARN backtrace. With panic_on_warn it panics.

That is the same splat the commit message says this patch removes.
Nothing later in the series seems to touch this path either.

Is the ASSERT_RTNL() in igb_write_rss_key() actually needed on the
resume path? The ethtool callers that change adapter->rss_key hold RTNL
and go through igb_ethtool_begin(), which resumes the device first. So
it looks like the key can't change under a runtime resume.

If that's right, would it make sense to move the assertion to the
ethtool callers, or to pass rtnl_held down, rather than leave this one
in place? Otherwise the RTNL-less resume path from ac8c58f5b535 still
warns after this fix.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
