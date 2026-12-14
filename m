Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264927;
	b=0SpG3KB9vT+RUjUvgemLQLigM/LwsmHLvQ7lNbWYymsHu00ZWxCtDo8jVPWgZzDtYrW1
	 eB8tI4M8fHX7oRSHCQXkL2x9GoNOdN6mP/ZThI3RzY0JPqVz52i5kL6U4aaw47SBdNHu7
	 oYXp6Q/GVoUvebvGqw6XDf/5N2OIiMlVvM3TyvBtIzKNBFw6dBuY/nKbh8q7v8yGsm7Pt
	 e0xhmcx7YzmCj0TCsYlohUx4JPFWu/PCah7JWvgS/EhmtEG9/6FxSpPQCazI6mqqlKqbc
	 XhOIERw4pbIUQ35Uzdq4u3kN3wrJeDum9+TzY4UYwaFYhTXPT2WHFP7OlFl43sd8Fhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264927;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9MOt7twsElrgEeySyaxgTb7qvOGlqRuiRptDN+7eqBM=;
	b=ovt9fqd0tPY8phOVeNZcxusroAIxmEq7ObxE/1SGL5oZRS79ZPKp7XCqCpR1VU7tAJ0H
	 Sv/ku2DE7omP5dF5attkMuXe3wPUy93DOUnl87IwQ2QI8LG1+dLsvWvBj+ZKXlydMZcYP
	 SEwJTT9ZNRG5CYe+5SgszVFzA3NTeSMIElm9lVhwq8tPMwzC69I7lZK/mZEf2yBvulvTP
	 cjkZdmvJAEqMUNPX3szC0BzlXxTV01JDU8IZIsvJfMi7tejc4CCnsfVVyz7lHE4U6lR9X
	 QuHtzZIh5skSunjSiMKQan2lPe1+Ze+j/bBK6w1kPpGeZ7R4NlY6CsgqIvrz3/kUcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkkOwvG+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39110606A327;
	Mon, 14 Dec 2026 16:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkkOwvG+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564511F01568;
	Mon, 14 Dec 2026 16:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264926;
	bh=9MOt7twsElrgEeySyaxgTb7qvOGlqRuiRptDN+7eqBM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dkkOwvG+ttMd6fvciJlKZIu55cl2RMu/CDBchsFZfel30GVnxRbju0PvDp3dnvuwV
	 U8EbIEb575pjE2/Dv9KCxbMY3hK/Yp/L6bPzg0LqN5xFLtSrBEKagFeB+CA+AhQ0wq
	 ePiVZJqeP3PkhjRM36fSLGQ+r2uRQJmMu6jCKke7SiLaMie67SgLFKM1Qyyd8f0zhF
	 NXGhG9OK/8AtFqGBxGG7FBKq7rCeMaD/OZoOk3E7XDcUrKJXIxr8Y1+cOV5o0qln2b
	 b6trWSejF5x8ONMS56haQbn/BrtD6pYkfISvFS7eAz9Egti1H0LuGR4KaoS+XuJ8w2
	 /gDoTmWkQ4lHg==
Subject:
 Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can wake up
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
Date: Mon, 14 Dec 2026 16:15:24 +0000
Message-ID: <179726492490.3136.13972234952777317949@kernel.org>
In-Reply-To: <20261210153450.1913294-7-antonio@mandelbit.com>
References: <20261210153450.1913294-7-antonio@mandelbit.com>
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

- [Low] The comment this patch edited in __igb_shutdown()
  (drivers/net/ethernet/intel/igb/igb_main.c) says that…

--

igb: only allow runtime PM if the device can wake up

This patch adds igb_schedule_runtime_suspend(), which schedules a runtime
suspend only when pci_dev_run_wake() is true. The watchdog task and
igb_runtime_idle() now call it. Devices that can't signal a wake-up from
D3 therefore stay active and still notice the link coming back.

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 2907a78b97c9b..8bd2f504be38d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9612,7 +9620,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>  	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
>  	 * waits for the suspend to end: waiting for RTNL here would deadlock.
>  	 * Only try to take it: -EBUSY keeps the device active, and
> -	 * igb_rpm_retry_task() schedules a new suspend.
> +	 * igb_rpm_retry_task() schedules a new suspend if it can still wake up.

[Severity: Low]
This isn't a bug, but the comment gives only one of the two conditions
for rescheduling the suspend. Should it also mention the link state?

igb_rpm_retry_task() doesn't schedule anything itself. It calls
pm_runtime_get_sync() and pm_runtime_put(), and the put runs
igb_runtime_idle(), which only reschedules when the link is down:

igb_runtime_idle() {
    ...
	if (!igb_has_link(adapter))
		igb_schedule_runtime_suspend(adapter);
    ...
}

If the link comes back up during the retry, no new suspend is scheduled,
even on a device that can wake up.

The comment above igb_rpm_retry_task(), which this patch also edits,
gives both conditions ("if the link is still down and the device can
wake up"), so the two comments now disagree.

Perhaps something like "schedules a new suspend if the link is still
down and it can still wake up", or just a reference to
igb_runtime_idle()?

>  	 */
>  	if (!runtime) {
>  		rtnl_lock();

[ ... ]

> @@ -9782,13 +9790,13 @@ static int igb_runtime_idle(struct device *dev)
>  	struct igb_adapter *adapter = netdev_priv(netdev);
>  
>  	if (!igb_has_link(adapter))
> -		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
> +		igb_schedule_runtime_suspend(adapter);
>  
>  	return -EBUSY;
>  }
>  
>  /* Resuming and releasing the device runs igb_runtime_idle(), which schedules
> - * a new suspend if the link is still down
> + * a new suspend if the link is still down and the device can wake up
>   */
>  static void igb_rpm_retry_task(struct work_struct *work)
>  {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
