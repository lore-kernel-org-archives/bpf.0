Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618156;
	b=JAtX4RkbLN1Nh7i7Jg5IM937p8tmNoqcH9P9HHghvG1v3RikP5+VRNTsfeWVAVOL4MQH
	 j/Tih/pa6aZQ0ISTuvTwmCafLwSJcywMPeZxpZrsW+6M27c4PQzs4BT930KGVtkhpXAju
	 If3cLdROcFajE8g3ViXB0gNZSDlZ1VE6Ikc125zTKVQt9JTSzdfFrprZnagos6lGlln0b
	 3cB9hI9lf+9FJMxyyrohrn/fvuXbMjqzvAGz5XaO6/ICVqAQWwbcJeXUhoKcjAPKJxqW5
	 TEOi78ddYlamNQph5mFdeeWi3HQg6g+qGp7ZAXxiP3FnZz0bHbz11VjqLEvbqjLguMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618156;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I42gwGzWfhCvN+pOOtd70x3TycoRgSrgEuzBUPgIgo0=;
	b=IUC594PZg+4wKRp4L7VVBkrqltZC1L3Esjrv0iw0KQl1tUNBkI3VhyV43VYt2Id08Nkd
	 GLuFsuD2lynKG8aHt5eNMZzO/CaeE+dYUEeSMXIGuamjTaPSVDdCc21PpeMVHeW0iEu3N
	 SBeHNCJbBb2bwawammSZZF1zTIvg0+lhl6eVtn0RenVxsJuFV1iNcYSFxWjwx+IqrM4Yd
	 ciopDQV7AgbLfIp6y9dvfGtzXyQA4+hS6Tjg2mFyjgWFJ7We88tY9B4E90qwTPX+HPQSY
	 ZsqMqJTMyouSPoAEugwyJcMxlkWK5kT5GF802K6++a2yeKy8iJKGU9Rx3fkUwOYMRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE5cI433;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCE2606A680;
	Fri, 18 Dec 2026 18:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZE5cI433
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 121011F000DA;
	Fri, 18 Dec 2026 18:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618156;
	bh=I42gwGzWfhCvN+pOOtd70x3TycoRgSrgEuzBUPgIgo0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZE5cI433e2P2Qam/ywZ1EMBWwV4u8hoU+wrU3SkJYfyDRWZqSu7CsdURXbpq4QAAe
	 BFdN4I3N2mbyjLJ3asJuunD3GqrBBliwczOS6shWtDZuncpc/O19F20YMvwuygQ98C
	 SkK9nJ35hPhDTrx2lCNJHVQsx3+K41ODc4hLztFfb/Yw/YsfmXTOie6EsKsO+yyjS5
	 FeY6ARz9WWfuYZ23zsUWE+FhlVp6Nq1z9fFfh+7ZCrF1jOLv+qgdItY1Jq2ksj1tAy
	 tVRufptxvmHKSNZotIXFvnlbOqrHbIOXx+VTRDr9YgP9vpToFs52vB3QROFAovd3wk
	 VE4cJ7AQWybEw==
Subject: Re: [PATCH net-next v10 3/4] net: bql: provide support for dql
 coalescing for software interfaces
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 david.laight.linux@gmail.com, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org, carges@cloudflare.com,
 mfreemon@cloudflare.com, toke@toke.dk, leitao@debian.org,
 kernel-team@cloudflare.com
Date: Fri, 18 Dec 2026 18:22:34 +0000
Message-ID: <179761815465.3147.8956483319593174176@kernel.org>
In-Reply-To: <20261214164113.34508-4-simon.schippers@tu-dortmund.de>
References: <20261214164113.34508-4-simon.schippers@tu-dortmund.de>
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

- [Low] net: bql: data race on dql->last_reap and stall_thrs in
  bql_set_stall_thrs()

--

> diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
> --- a/net/core/net-sysfs.c
> +++ b/net/core/net-sysfs.c
> @@ -1639,7 +1639,18 @@ static ssize_t bql_set_stall_thrs(struct kobject *kobj, struct attribute *attr,
>  		dql->last_reap = jiffies;
>  	/* Force last_reap to be live */
>  	smp_wmb();
> -	dql->stall_thrs = value;
> +	WRITE_ONCE(dql->stall_thrs, value);
> +
> +	/* Let every completion keep last_reap current from now on, see
> +	 * dql_completed_batched()
> +	 */
> +	if (value) {
> +		/* Pairs with the smp_mb() in __dql_completed_batched(), so
> +		 * that it does not undo the reset
> +		 */
> +		smp_mb();
> +		WRITE_ONCE(dql->coal_step_shift, 0);
> +	}
>  
>  	return len;
>  }

[Severity: Low]
This converts the stall_thrs store to WRITE_ONCE(), but the two
accesses right above it stay plain: the read of dql->stall_thrs in the
!dql->stall_thrs && value test, and the dql->last_reap = jiffies store.

Before coalescing that store was harmless, as dql_check_stall() returns
on !stall_thrs before it ever looks at last_reap. With
__dql_completed_batched() that ordering is gone. Whenever
coal_step_shift is 0 (e.g. after dql_reset() or with a limit below 16)
it does READ_ONCE(dql->last_reap) before it looks at stall_thrs, so a
completion on another CPU now reads last_reap concurrently with the
plain store in bql_set_stall_thrs().

The hold path in __dql_completed_batched() also updates
dql->last_reap = now_j without WRITE_ONCE(). Since
netdev_queue_attr_store() takes no lock, two writers to stall_thrs can
race on both fields as well.

Nothing breaks badly here. The worst case is a missed stall check for
a jiffy or a slightly off stall_cnt/stall_max. But KCSAN will report
it, and the series already goes to the trouble of marking the other
accesses.

Could you use READ_ONCE(dql->stall_thrs) for the test, and
WRITE_ONCE() for both last_reap stores, here and in
__dql_completed_batched()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214164113.34508-1-simon.schippers%40tu-dortmund.de
