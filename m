Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003311;
	b=vf4MTOnMNnSk74P/3ZjHaMUynfVR1hZJ55inE39xTYmtTYahQ6LwRFT4vDOChrpExy19
	 XgyJ/xwFvKQEHKKKL0gvjNzk0Tbe3wUMLgZh51ZwcSA00+19BXKsBAn7Rng5rEWluLntN
	 Fe8KfW+k8CkrUZbCY2hjCuyjfUx9ndyWbwmIN/Zt42WfyrxwPcf8ViRTwj4jrqg9ZhVVC
	 M6+53gCGT5pdHkG4QLrivbpEZQFEL9PXqhQ4BakTqGof3B1dr5uWzpmxyS76n3HYiU9Dk
	 ZU/XuP7xLbyqGLmw0VmbVRHSbHjKzihWeq3PIeId/RsvtVSKVkgMp6bTKUcAvsvSGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iyU+NWbPI4blmHSRGXkH7HTnxWxlRWKAy7Norpa8T4s=;
	b=0mF2M4Qx8sNUtQ6eziFbc0BXOy+eJActMOzhFtlbIAHpp3iesNRJ4FL0OYDWHkjmAo+d
	 d37qINLSnUBUWZirSXKx3FBqr1ZVk0mCt/xEZqpowAXL2d0V/nYpQcVL0UdmmQmKYzGFM
	 74HTjJb80Wol2SvxK1J2Iykt/mmiA+6rxkx3V0sbI/G+Nf9GY86MSluA31mRKLSAF0TEi
	 2RwGJJTzfAAOoR/YXHQNT97Ftd5V+EV+wJrUB3tKZtp4mMUcEGyyjts/utiALJD7LkmB+
	 11/mefxMbifE8PJg+lczh2k3sqKVz7H0m9Ry4BF9MdjMnOrgSOa/y/cYlkoKWRcO/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZcfy2pm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC678606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZcfy2pm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572421F01563;
	Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003311;
	bh=iyU+NWbPI4blmHSRGXkH7HTnxWxlRWKAy7Norpa8T4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mZcfy2pmViKIcmpfbXmb9c/m7bHBIzD7N5z3FzsuGAqJyZUAyzUkl4lcX6r/zI3/f
	 nTxaLnuKf8emXChXqZcBWhqgbv5kutVy3oejUqIp3RDauYiyS8Dr+qMoW7WtzbGis3
	 6SzhxS9EAlxMUXiAcjtuCIEk8HViu59PBK/Masfv0enbpmuXrkl7wDfnceIfNjiZpj
	 I4Uen7iPJHbUEpiNIF8MDO/vg7u9LYMHbsg5/E+fhhjygioN3sVfMYD8ZI/IplU8Lj
	 Uw7jB+YRDcNc0ogBiZAmK82gw8nQ+WcdZFr7V25zEPKBkmYi9aCDRNp1TOR++JFYeS
	 ZGB3sGQvUcqhw==
Message-ID: <sashiko-outbox-263832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime
 suspending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-2-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-2-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 15:35:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: igb_rpm_retry_task() can wake an already runtime-suspended
  device
--

commit 406aa84c953495d54b4a13fb785f47c8f335dfdb
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: don't wait for RTNL when runtime suspending

This commit avoids an RTNL deadlock during runtime suspend by switching
__igb_shutdown() to rtnl_trylock() when suspending at runtime, returning
-EBUSY and scheduling igb_rpm_retry_task() to retry when RTNL is held.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 131df3e09ba14..2fb9615d3bab3 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9665,6 +9679,18 @@ static int igb_runtime_idle(struct device *dev)
>  	return -EBUSY;
>  }
> =20
> +/* Resuming and releasing the device runs igb_runtime_idle(), which sche=
dules
> + * a new suspend if the link is still down
> + */
> +static void igb_rpm_retry_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
> +						   rpm_retry_task);
> +
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	pm_runtime_put(&adapter->pdev->dev);
> +}

[Severity: Low]
Can igb_rpm_retry_task() wake an already runtime-suspended device?

__igb_shutdown() queues rpm_retry_task on the CPU-bound system_percpu_wq
via schedule_work(), while pm_wq is WQ_UNBOUND.  If the work item is
delayed past a subsequent runtime suspend on another CPU,
pm_runtime_get_sync() resumes the already-suspended device:

CPU0                              CPU1
__igb_shutdown()
  !rtnl_trylock()
  schedule_work(rpm_retry_task)
  return -EBUSY
                                  rtnl_unlock()
                                  pm_runtime_put()
                                    pm_schedule_suspend(..., 5s)
                                  ...
                                  igb_runtime_suspend() /* RPM_SUSPENDED */
igb_rpm_retry_task()
  pm_runtime_get_sync()  <-- wakes already-suspended device
  pm_runtime_put()

This wakes the device from D3hot back to D0 via igb_runtime_resume() ->
__igb_resume(), re-allocating interrupt vectors and rings and resetting
the hardware, only for pm_runtime_put() to schedule another suspend.

Calling pm_runtime_barrier(&adapter->pdev->dev) followed by
pm_request_idle(&adapter->pdev->dev) would wait for the -EBUSY suspend
to return to RPM_ACTIVE and queue an idle check only if the device is
still active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D1
