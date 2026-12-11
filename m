Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003314;
	b=PWciejKXPNd9GcheMR+YNpKNexnW41qsf9ePfWfI0zrZ0UslB9HWCe8Jz+QlAwu65UbD
	 G67HbMnj3Q1hwhOlpT6/BtReeWK3SdMMHha4jksvTaHJhgBZ+N4uD1PCk1b9lGFh2GpIu
	 W2JakCmmrDwzPj+OTQOdix66n4qwtuXRx208D3WxADdncQ5XU1nMu5KSoadsZytHm0/LB
	 mV4ey9J58IA/FCKmrGwIndrs1tDGFMbynarlingFHJAbHJkV2e2m8NuPahcT1OTp54yeF
	 PBG1x85fT0NynxB3WE66IjnktHCfRDX14P/4O0Xr+OJPESE6+DdOP7YVbNhgog2cWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1jBiMe9Yl44ImRs6xfyozS5psy/jPmA/NqN/7ncI2Bs=;
	b=3vVhAezci6p9TpFzdis9XpR3AtW67dhaEdwlLxFp9V9N9Y/5Y4h3se1yVYgWBOuBPz6+
	 pgvCdCUGQZTCnHeB53vAN/RhHnPvtkYt4/DSOokzmcSWre27KqhMVKuCZiA9IJRcfoa8t
	 p5Da6h/DWNIC6VAd6l4ZadMIq95AaTe4W1KT4aABv5vWRJm3Mncx3VZbeUZHsLncJ4eba
	 n+Mp71uW3/r6231z1b2lZiP+R6F9gsm3F3a/Fg68Hrbcc4fqRiU4rM1p28zQ8PT0ZPWat
	 fVsOuY8XvbAsgEkLsv5haLxtA+I44vhusJG8JaVmL8ns9TB01pnxXlaGfUTGazvDOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52Ewu01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99E2606A32D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52Ewu01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC021F01563;
	Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003314;
	bh=1jBiMe9Yl44ImRs6xfyozS5psy/jPmA/NqN/7ncI2Bs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J52Ewu01bZHb0x3Zs474HGiGCwtIluet1DoiCb7qb+E5SWxpkaldYyZK8Pj/QQVgB
	 89IYkXMHTB6MN6EFEN8+XQ8XnyEaZ8mZi/Ho5G0lzIwsk7D8HS2Mh9hjePnV0bqyeZ
	 TfJKfcblFFCSqiAM7PMTs8fNsEEVCWbEZH7ru4/ifuiqEjowh2eLprfB/zWHI5cClr
	 Rp1arkfHRecnv7k1DTmgGxW+Fnqh38HHL0MOLPScqhUZOK56eSeYi8/6q5OL+u5y1E
	 iuwqcs1Axx4MGx/kXj4VTh5oHgtQssA9t8wTV4WwjI9vwsQO1wPssZlV4q4X3rT+/n
	 ICvuHd9M5FxVA==
Message-ID: <sashiko-outbox-263837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can
 wake up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-7-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-7-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: TOCTOU race between pci_dev_run_wake() check and
  igb_runtime_suspend()
--

commit 4b371c361ad5a5eced376c561f667c399da24e33
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: only allow runtime PM if the device can wake up

This commit adds igb_schedule_runtime_suspend() to check
pci_dev_run_wake() before calling pm_schedule_suspend(), avoiding runtime
suspend on devices that cannot signal wake-up from D3.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 2907a78b97c9b..8bd2f504be38d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -5658,6 +5658,15 @@ static void igb_watchdog(struct timer_list *t)
>  	schedule_work(&adapter->watchdog_task);
>  }
> =20
> +/* A device that can't wake up wouldn't notice the link coming back while
> + * runtime suspended
> + */
> +static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
> +{
> +	if (pci_dev_run_wake(adapter->pdev))
> +		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
> +}
> +
>  static void igb_watchdog_task(struct work_struct *work)
>  {
>  	struct igb_adapter *adapter =3D container_of(work,

[Severity: Low]
Can pci_dev_run_wake() become false between this check and the actual
runtime suspend?

On a device that can wake up from D3hot but not D3cold, root enabling
d3cold_allowed via sysfs can race with igb_schedule_runtime_suspend():

CPU0                                  CPU1
igb_schedule_runtime_suspend()
  pci_dev_run_wake(pdev) -> true
                                      d3cold_allowed_store()
                                        pdev->d3cold_allowed =3D 1
                                        pm_runtime_resume(dev) /* no-op */
  pm_schedule_suspend(dev, ...)
  ... (5s later) ...
  igb_runtime_suspend()
    __igb_shutdown() -> 0
  pci_finish_runtime_suspend()
    pci_dev_run_wake() -> false
    __pci_enable_wake(..., false)     <-- D3cold without wake-up

Because runtime_status is still RPM_ACTIVE and no suspend timer is armed
when d3cold_allowed_store() runs, pm_runtime_resume() returns immediately.
igb_runtime_suspend() does not re-check pci_dev_run_wake(), so the device
enters D3cold without wake-up and misses link-up until manually resumed.

Re-checking pci_dev_run_wake() in igb_runtime_suspend() and returning
-EBUSY would close this window, since a d3cold_allowed_store() arriving
once RPM_SUSPENDING is set waits in rpm_resume() and immediately resumes
the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D6
