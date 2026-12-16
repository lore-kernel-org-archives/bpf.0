Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383010;
	b=LFSvjAJd1VeVgLmIDq68/YcU9VzNGkCGQcuOHeXVTCaQVTQbA3gq8GiyKR1uHMIBpqdg
	 hYzEBHc44XPAnmsMOREeFVNOvxuQMcBS5nPHhdv6aT/KC5RwWhIoCmY3HI9jsJmYlI4bZ
	 Ydb8/HYQdA6ZV1X4ao8bJSh90tmD3WRym3dLGtGGTviWRY1CzhJBnu0ZUO/SJENh5yGdn
	 TLZeCzxX5B47CfcNPEJ3/eYnJmedMMKr6jpz42itBS0CbytcxyTocr9CjB70o87TcE2qN
	 K2HmwnRK7aNM7NJUsT8BFGslpuivIkuu6BlFYExbtFJaQ8Di8DTf7zDSZ1uahktH4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383010;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zc71bfDkLCqoyqyRN2UeOxzssCtmAsxvHkNh9tnfTNo=;
	b=GD+EroWSWS9+HbK141K8v/Q94Y5zpViQ+whHi+JiDhkEd3UfH51hywsXL+jTMxpD3Ok8
	 ob3HSIgg4k+1zMsdLz7uWm25YvbLMUkJAOPODY68fwm7YZQTfDdUUDrVrxRmUkVZRhJx9
	 /lXuzEXXgASHd4Sz4LHO3J8h6SdyW2lBsJmZhdElk7e92gbsQyJa/zaBWInwMTNyjJsQA
	 OJowjzbX5dncXLev48jhXxs02OqmDNwd7lOLtuxm2EyQzDGe82DzYquOLPnbfHJ3Y1Kvi
	 DULwXip5eLhR73YnHqRSOTpTYi0oU9jxcGIraFrX7f6oLDedFjmlseFjiYGIwEAmDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6Ucy90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BEE606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AL6Ucy90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997191F00936;
	Wed, 16 Dec 2026 01:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383010;
	bh=Zc71bfDkLCqoyqyRN2UeOxzssCtmAsxvHkNh9tnfTNo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AL6Ucy90zItICBfFV6DkaJnIFobQXJ9nta16TspmkPS4cIocaNdDZHbnNm67+DMut
	 sAGfkA6MxORseWS3sqDgPYKbWq4AYXAAHeixc7LmZcPPA+y0iaOtz+GXdaQL7LtbQ0
	 ORLHh8iEapi5lZIfpgKz3UzIitzUj1l5ONu0zLSRsZvsl+KFeFbN5y/Rud+WyMjfJz
	 Tciz7GoQxMWhBb3aPb/JTBL2VxKF/565pjoFFaJttWP4K59kV8vJ2kF3SifbyJojxx
	 JqblwR4lvNxa/uSMQWqHgKBzyBfBs1pQ6T2j24muPm6d1cg2jrcHnxE52kM5h9bkef
	 s7UAp5lbPygTA==
Message-ID: <sashiko-outbox-271757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] selftests/bpf: increase timeout for
 timed_may_goto/nested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eduard Zingerman" <eddyz87@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261216005616.1503668-1-eddyz87@gmail.com>
References: <20261216005616.1503668-1-eddyz87@gmail.com>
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
Date: Wed, 16 Dec 2026 01:03:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: fragile 10s timeout and unthrottled redirect loop
  in nests()
--

commit 944d80f67d75b663d4b0c7b6c16de6267ca3c2d5
Author: Eduard Zingerman <eddyz87@gmail.com>

selftests/bpf: increase timeout for timed_may_goto/nested

This commit increases the bailout timeout in the timed_may_goto/nested
selftest program nests() from 2 seconds to 10 seconds.

> diff --git a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c b/to=
ols/testing/selftests/bpf/progs/timed_may_goto_user.c
> index 709c3a12ea402..ba6496e4afd07 100644
> --- a/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
> +++ b/tools/testing/selftests/bpf/progs/timed_may_goto_user.c
> @@ -258,7 +258,7 @@ int nests(struct __sk_buff *skb)
>  	while (can_loop) {
>  		bpf_clone_redirect(skb, 1, 0);
>  		/* give up, so that the test fails and doesn't lock up */
> -		if (bpf_ktime_get_ns() - t0 > 2000 * 1000 * 1000)
> +		if (bpf_ktime_get_ns() - t0 > 10000ULL * 1000 * 1000)
>  			break;
>  	}
>  	return 10;

[Severity: Low]
Will a 10-second timeout leave enough margin for timed_may_goto/nested on
slower CI runners or debug kernels?

Because nests() calls bpf_clone_redirect() on every can_loop iteration,
reaching the 2 * 65535 trips needed for may_goto to expire allows at most
~76us per redirect before hitting the break path.  That leaves only ~1.5x
headroom over a 40-50us VM, which lockdep or KASAN kernels can exceed.

Each run also spins continuously under local_bh_disable() and
rcu_read_lock_dont_migrate() in bpf_test_run() for 5-6+ seconds instead of
the ~250ms budget documented in serial_test_timed_may_goto().

Calling bpf_clone_redirect() periodically (for example, every N iterations)
would still exercise nested invocations across may_goto slowpath checks
while keeping runtime near 250ms and removing VM-speed sensitivity.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216005616.1503=
668-1-eddyz87@gmail.com?part=3D1
