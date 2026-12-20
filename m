Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764574;
	b=xxpBdds8S4Fcx20o82kU8lbzvIcnPYMV+VYzutCR6DlN7jrbbdogjQkz8mbLgI8bZ34i
	 I9hQy2gH11/G/lNwgc6bv9SD+HVIaBDNLH0HoAxxMpzcquK+oO78kprS2s4qtqq57E3yx
	 4WANzrZDaw6IipD0Mv7C+x/C4VifbLQSegf4uju6lyVKyxoyfImOaEtQ6U9yEO0qdS/hZ
	 bbwLy7Kv9NNCOezPbo7FAKmO+jtZumm4jxFck3RUDqQjq+bEdmkJhxEo8UY++kM2rRWEX
	 OGlgd4Ie60QGiHbpWKW/xzuwIxXqH5BUIxyQMYVNk4XyysHIymlrzbjAMWdg851Lfpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764574;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5tzBz55L353hiDR5O48qYU+wpGjRSFYU2hbe8HlK1Lk=;
	b=gfnLW9INYcBsxHgoNzQlkC+1mgAh2dZgR8Uq7BJx+jZd8sdabpoVU0iFVn9Jm9obxMhU
	 //cFSEylrZDsc0lhOa9miOvmMFmUO4GjVe30OIm/JZLfOO8aKiV/aiJIU5nYSxTH5csfn
	 MI9wpXAfbdOKl7GedtfP3tvpXOBnmn3NtsATo46I6TcX+MKNQurO1JqOYBdDnrR/q2wDc
	 7XsGqmHRwfQS06auVkICZbgwJqc885kjgrjcVihzE6Cd0wAyphwHNI9BVhzZm1eedaoAk
	 LKXaULFfveKuZBY2MS6AeYcBRNUvIdNmZHR1ZaBiGJfNOqKpkIHzVxr7vVW6jUIpDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evm5tGyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0B7606A32F;
	Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evm5tGyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708801F000DC;
	Sun, 20 Dec 2026 11:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764573;
	bh=5tzBz55L353hiDR5O48qYU+wpGjRSFYU2hbe8HlK1Lk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Evm5tGyY29EUbcTMr3bh7hdi3YV9tD73Xyg01OJrf79rqepP2jdkAzR9a3ZdxGQvq
	 EfWlRrStlsyyw//lSCI7nsWiofIc7Tgujvzjx8X5rjRTul+eickdvRhmcRQj6xoSH8
	 TEzCydIwNIyhZO6VtH0YWQvGwoi4qZ5fcyt2ICodawYTeQIKfRXWFhg7pkreO4ksPR
	 nTIufx4ffUnwKdHwZa0Cej2Jg44bsHK4TsOKxuuoRNmQZWraHcrgmksxvj9kUJ7sza
	 7FofAbtDfVR0pWAEE1Tqo3FvLPAz3605Qw0VOW/O0cqR6cbU9N6QB4bPpWEE9ZswqJ
	 B2wkyFBCh5rEg==
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from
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
Date: Sun, 20 Dec 2026 11:02:52 +0000
Message-ID: <179776457200.3147.5237483525725191840@kernel.org>
In-Reply-To: <20261216102346.2580138-5-antonio@mandelbit.com>
References: <20261216102346.2580138-5-antonio@mandelbit.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In the commit message body of "igb: fix RTNL assertions when
  resuming from runtime suspend", the patch does not say that it depends…
- [Low] The new comment above igb_rtnl_resume_task() in
  drivers/net/ethernet/intel/igb/igb_main.c names the wrong guards.

--

igb: fix RTNL assertions when resuming from runtime suspend

On runtime resume, which runs without RTNL, __igb_open() no longer sets
the real queue counts or links queues to NAPIs. A new
igb_rtnl_resume_task() work item takes RTNL and does that work instead.
Until the work item runs, igb_xmit_frame() drops packets for stack queues
the device no longer has, and the RTNL assertion for the RSS key moves
from igb_write_rss_key() to igb_set_rxfh().

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index d11bb83ff70ab..7b93c0d53c381 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4169,10 +4172,45 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
>  
> +static void igb_link_queue_napis(struct igb_adapter *adapter)
> +{
> +	int i;
> +
> +	for (i = 0; i < adapter->num_q_vectors; i++)
> +		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
> +}
> +
> +/* Some settings need RTNL, which isn't held when resuming from runtime
> + * suspend: apply them from here instead, if the device is still up. Once
> + * it's resumed, no resume or suspend can run until pm_runtime_put(). There
> + * are no q_vectors after a failed resume, or a system suspend or shutdown
> + * that started after the runtime resume.
> + */

[Severity: Low]
Is this comment accurate about what guards the work item?

The usage reference taken by pm_runtime_get_sync() only blocks runtime
suspend. A system suspend through igb_suspend()->__igb_shutdown() with
runtime == false can still run, and so can __igb_resume() with
rpm == false. Both take rtnl_lock(), and that is what keeps them out of
this work item:

__igb_shutdown() {
	...
	if (!runtime) {
		rtnl_lock();
	...
}

The next sentence of the same comment also says a system suspend can
start after the runtime resume.

The part about "no q_vectors after a failed resume" only holds when
igb_init_interrupt_scheme() fails. __igb_open() can also fail during
resume, in igb_setup_all_tx_resources(), igb_setup_all_rx_resources() or
igb_request_irq() on the MSI or legacy path. Its error labels free the
IRQs and rings but never call igb_clear_interrupt_scheme():

err_set_queues:
	igb_free_irq(adapter);
err_req_irq:
	igb_release_hw_control(adapter);
	igb_power_down_link(adapter);
	igb_free_all_rx_resources(adapter);
err_setup_rx:
	igb_free_all_tx_resources(adapter);
err_setup_tx:
	igb_reset(adapter);

__igb_resume() doesn't clear them either, so adapter->num_q_vectors
stays non-zero.

After a failed runtime resume, the num_q_vectors check isn't what
protects the work item. pm_runtime_get_sync() returns -EINVAL because
power.runtime_error is set.

A failed system resume doesn't set runtime_error, and the runtime status
stays RPM_ACTIVE. Suppose a work item queued by an earlier runtime
resume is still pending at that point. It would see pm_runtime_get_sync()
return 1, netif_running() true and num_q_vectors != 0. Could it then
call netif_set_real_num_queues() on a detached device and link the stack
queues to NAPIs that were never enabled?

Could the comment name RTNL and the return value of
pm_runtime_get_sync() as the actual guards?

> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev = &adapter->pdev->dev;
> +
> +	rtnl_lock();
> +	if (pm_runtime_get_sync(dev) >= 0 && netif_running(adapter->netdev) &&
> +	    adapter->num_q_vectors) {

[Severity: Low]
This work item takes RTNL and then resumes the device synchronously.
That is only deadlock-free if the runtime suspend path never waits for
RTNL. That guarantee comes from the earlier patch "igb: don't wait for
RTNL when runtime suspending":

__igb_shutdown() {
	...
	if (!runtime) {
		rtnl_lock();
	} else if (!rtnl_trylock()) {
		schedule_work(&adapter->rpm_retry_task);
		return -EBUSY;
	}
	...
}

Without that patch, __igb_shutdown() calls rtnl_lock() unconditionally,
including on runtime suspend. If a runtime suspend is in RPM_SUSPENDING,
rpm_resume() here waits uninterruptibly for it to finish. Meanwhile the
suspend waits for the RTNL this work item holds.

Should the commit message body state the dependency on "igb: don't wait
for RTNL when runtime suspending" and on "igb: resume the device before
changing XDP or XSK settings"? The only mention is the "patch 1" remark
in the notes below the --- line, and those notes are dropped on apply.

The patch has Cc: stable, its Fixes: tags differ from those of the
prerequisites, and there is no "# depends on" note. The other patches
in the series that have prerequisites name them in their bodies.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
