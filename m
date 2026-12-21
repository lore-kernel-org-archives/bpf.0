Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877399;
	b=lroFD0EW02yUxVj2EmLGTsTQSLNN9ojtqu7lUW61MZSALjTWdxIIOXWuDKoo3cnNcHR5
	 JRllIUytG+gjSngmB0WOYhAswVKjTilB4Z202TB91x95cqYXqW7LMlAQnu9RpOcyGFSHD
	 f9I/DqUWmVNn8lEITkXZjj9/AAFLnI379c0/0JdUHd0ospPxyuud3szZ7LT3il6bvid60
	 LYQ3vm3tSt0f+M6kFVKQImyyU6QLEM1CIPSUHFLnpwCy1EWRmoRbgekDgOEe88Llqf+Qy
	 +IfZRXfbdGfKqljlT29O0LpLwArddDebsNKOjpQT1dojurCBIOJMYKp8GdWH6Hhj7jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jjuawg9sCAOEUiOanZxGaNBlfrNjfhcMsGvJFYKdLW0=;
	b=iBG0osKdiAUFVrM9bdnQnESURWKFjOknA/kWm2OrKYY8TxczOqu0XAc4ZyAYa67ns+U+
	 eztx3O6FwkA0qqp4erUCTJx4TGJCKNgzeJGJpf5GeErRTDStI+8dykBGhqoANOOA7f0Z+
	 A38Gngyd0/MxBHtz2gR4rae1jmXCwKKrmkq06gMj4XV4449uSBhhNMWie3/PeqeuhdrUK
	 3RSLrvSpfTNdx3CtijupFSoLBqDt9YCBTq6fvjiAAJPZ9FpZIElNB5r8JJhSk/nrhkUBL
	 V75b6oWIgT5qL9HIWTDufUIhTKwc26E1JB7wtDmam25pJXg2HbD1tMPFzNaDp6opV+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COlMs67H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE73F606F652
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COlMs67H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F1D1F000DB;
	Mon, 21 Dec 2026 18:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877398;
	bh=Jjuawg9sCAOEUiOanZxGaNBlfrNjfhcMsGvJFYKdLW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=COlMs67HPxFshiQ8rCA7NhWZFIbb4whRXqjC87XeyoYYcZBc2Wwo249zRkFu/L6Ty
	 Q7a+ey6gJ1NvpQH2X9yOiMmoBY5e2IwBt9h+seqxODCIc/gaAMNk2j6Fqxkbx+9ble
	 cNjxqTH/nMggVY3f097pRwbthVxRWTOnPG7HR9QxJG9KkGMYg5C9NDYhkOxyfMt1B+
	 egHpEM8fNSqo/1E4oIri0k8gwxDoCHloA4oi1scnfWyAejxvXgZ5W3vOmJF3+zDYU9
	 JCG6FIyXXBpDZvYEsuwm1rbtSpv7TqhyskGgkTSdl4iAczeLkgUcuAAolIT/wyKZIr
	 F5vTcEX/WQ76Q==
Message-ID: <sashiko-outbox-282393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] selftests/bpf: Test
 bpf_send_signal_task() from kernel thread context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261221171316.1184659-400-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-400-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:23:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: send_signal_kworker fails without
  nmi_uaccess_okay() fix
--

commit d81466b235ee86f9a65027d8c143401be1cd48a6
Author: Aditya Sharma <adi.sharma@zohomail.in>

selftests/bpf: Test bpf_send_signal_task() from kernel thread context

This commit backports a BPF selftest that attaches a program to
tp_btf/workqueue_execute_start to test calling bpf_send_signal_task() from
kworker kernel thread context.

Link: https://patch.msgid.link/20261001072449.1377267-3-adi.sharma@zohomail=
.in

> diff --git a/tools/testing/selftests/bpf/progs/test_send_signal_kern.c b/=
tools/testing/selftests/bpf/progs/test_send_signal_kern.c
> index 176a355e30624..f9c4496d9fe11 100644
> --- a/tools/testing/selftests/bpf/progs/test_send_signal_kern.c
> +++ b/tools/testing/selftests/bpf/progs/test_send_signal_kern.c

[ ... ]

> @@ -60,6 +61,34 @@ int send_signal_tp_sched(void *ctx)
>  	return bpf_send_signal_test(ctx);
>  }
> =20
> +/*
> + * Send a signal to a task other than current, from a context where curr=
ent
> + * is a kernel thread. No filtering on current is possible here, so this=
 is
> + * driven by target_pid, and gated on kworker_test so that it stays inac=
tive
> + * in the other tests.
> + */
> +SEC("tp_btf/workqueue_execute_start")
> +int send_signal_kworker(void *ctx)
> +{
> +	struct task_struct *target_task;
> +	int ret;
> +
> +	if (status !=3D 0 || !kworker_test || target_pid =3D=3D 0)
> +		return 0;
> +
> +	target_task =3D bpf_task_from_pid(target_pid);
> +	if (!target_task)
> +		return 0;
> +
> +	ret =3D bpf_send_signal_task(target_task, sig, PIDTYPE_TGID, 8);
> +	bpf_task_release(target_task);
> +
> +	if (ret =3D=3D 0)
> +		status =3D 1;
> +
> +	return 0;
> +}

[Severity: Medium]
Is the prerequisite fix removing the nmi_uaccess_okay() check from
bpf_send_signal_common() missing from this tree?

kernel/trace/bpf_trace.c:bpf_send_signal_common() {
    ...
	if (unlikely(!nmi_uaccess_okay()))
		return -EPERM;
    ...
}

In a kworker thread, current->mm is NULL while cpu_tlbstate.loaded_mm on
x86 is non-NULL, so nmi_uaccess_okay() always returns false.  Each
bpf_send_signal_task() call then returns -EPERM on x86, so the child never
receives SIGUSR1 and test_send_signal_kworker() times out after 10 seconds.

The prerequisite kernel fix modifying bpf_send_signal_common() needs to be
backported before this selftest.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-400-sashal@kernel.org?part=3D1
