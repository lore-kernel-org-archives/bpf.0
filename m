Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111132;
	b=V6RuGrkWREZH4tqL32aTwy4Xurx8s84CLARhbYEAkuuSJ8Bi3s0ePl3hM/tefiqtosUQ
	 XsJSTL2v71Cfsq5cQTFXagcDJ5RZgeQmlrJaIdJChincgEumL2K8o8FgtulUjnHAtfQkg
	 Tvfx15077Gezdy3JR0x0W8OC2uNe5GSnxUCBAvOK6MAXsVavsvHY2Nf81MVfjUTZ1aMiF
	 NcAQPglTHBvlYZTyY5QIyC7g0OHwo5pBDENuZA3N3naA/gf9N870D0JL1PQB7E5buaFH7
	 bwwp0UtiOFeG8b5QWoCFc4aKq067kKxAe6Pd3gQKhPONHDItLAa2noShonxME6dkWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111132;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pnAhFd/CkKh4Ffqn07QTlRQ1e4ZHibDwfo275cslkP8=;
	b=otlsuNYHyCSDjgBCMu/rRLRDW4HIZBJMM3EF6vB37ZBrk57GZ2uG7xkQRFCi6B05XcVH
	 6J7J3qokKgKMxxEwqqhlvB1u1pwnyFlh7BfkIokW9ixnhrpaLqIYqAXth6yBq5cTqqdZY
	 zYAN9/6hVKQuEQHDx2fPEF3JIoPwPx7EwpXgoe642oixJPGFERQUmPYRqzY4CsMMEm3ZT
	 u3VIHC8L1ZJbq1cp+NtnHPrZck3msYXghtTyf0m53Qh056YZ2wj7rz17q8NqHRR2PZ9Qh
	 7DH8K0qO/0qLgIydAWazpSIgY8OnBmLWkEUmjfwz6yfzrl4uU1slNOzcuYHf+46+KkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keqqRDmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B15606A687;
	Sat, 12 Dec 2026 21:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keqqRDmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CADF1F00936;
	Sat, 12 Dec 2026 21:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111132;
	bh=pnAhFd/CkKh4Ffqn07QTlRQ1e4ZHibDwfo275cslkP8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=keqqRDmKt5aP+CjsQVwDq4sY7WZyBlebgLMvduygwprvV1dLGKgG3afKepvWrbGVO
	 AaAUUqFUVc9okpo6or4tYEBR0qjU8doFrptYnZGkp0HhOJV100DwZr5gKr9i5yy7Pn
	 KBbIyij48rOXTaSBdzsl/bp73VsHVygW+r64bnYqDNC0AcCR6cnCZZYq8dt1hEJDLP
	 SL+GH2JKgxpYOdQToWMGjsWFP4HqYyY4+Ta/pVj5O0eHfA1W3HdLvAfLOZZ83ykCig
	 HD7FjiKyOEt05Do/1wjYCvurcn/2dBYZFz/tJeINTu1Qssq0f15HwI4ssmgTzb8O8x
	 JYLG64WQqM7OQ==
Subject: Re: [PATCH net-next v8 2/4] net: add dev->bql flag to allow BQL sysfs
 for IFF_NO_QUEUE/lltx devices
From: netdev-bot+sashiko@kernel.org
To: simon.schippers@tu-dortmund.de
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Date: Sat, 12 Dec 2026 21:32:11 +0000
Message-ID: <179711113106.3136.15092323523589870852@kernel.org>
In-Reply-To: <20261208190531.72492-3-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-3-simon.schippers@tu-dortmund.de>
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

- [Low] Concern: the new dev->bql flag has no writer in this commit, so
  the override in netdev_uses_bql() (net/core/net-sysfs.c) is dead code.
- [Low] Concern: netdev_uses_bql() is evaluated three separate times, in
  netdev_queue_add_kobject(), tx_queue_change_owner() and…

--

net: add dev->bql flag to allow BQL sysfs for IFF_NO_QUEUE/lltx devices

This adds a bql bitfield to struct net_device. When it is set,
netdev_uses_bql() skips the IFF_NO_QUEUE/lltx exclusion, so the
byte_queue_limits sysfs group is created for those devices. The check
is still gated on CONFIG_BQL.

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 694b6d29f6807..d59ed08e89891 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h

[ ... ]

> @@ -2537,6 +2538,7 @@ struct net_device {
>  	 *	upper and can't be replaced or removed through this device.
>  	 */
>  	unsigned long		xdp_from_upper:1;
> +	unsigned long		bql:1;

[Severity: Low]
This isn't a bug, but nothing in this commit sets dev->bql. Until a
driver sets it, the new override branch in netdev_uses_bql() can't be
reached.

Later in the series, "veth: implement Byte Queue Limits (BQL) for
latency reduction" sets it in veth_setup():

drivers/net/veth.c:veth_setup() {
    ...
	dev->lltx = true;
	dev->bql = true;
    ...
}

That gives the flag its user. Could the changelog mention that the veth
patch is the intended consumer?

>  
>  	struct list_head	net_notifier_list;
>  
> diff --git a/net/core/net-sysfs.c b/net/core/net-sysfs.c
> index 5c0402389c6d1..33561b46b592c 100644
> --- a/net/core/net-sysfs.c
> +++ b/net/core/net-sysfs.c
> @@ -1977,10 +1977,16 @@ static const struct kobj_type netdev_queue_ktype = {
>  
>  static bool netdev_uses_bql(const struct net_device *dev)
>  {
> +	if (!IS_ENABLED(CONFIG_BQL))
> +		return false;
> +
> +	if (dev->bql)
> +		return true;

[Severity: Low]
This isn't a bug with the current users, but netdev_uses_bql() is
evaluated separately at three points, and it now depends on the
writable dev->bql bit.

The group is created in netdev_queue_add_kobject():

	if (netdev_uses_bql(dev)) {
		error = sysfs_create_group(kobj, &dql_group);

Its ownership is changed in tx_queue_change_owner():

	if (netdev_uses_bql(ndev))
		error = sysfs_group_change_owner(kobj, &dql_group, kuid, kgid);

And it is removed in netdev_queue_update_kobjects():

		if (netdev_uses_bql(dev))
			sysfs_remove_group(&queue->kobj, &dql_group);

If a driver flipped dev->bql after the tx-<n> kobjects exist, these
results could disagree. In that case sysfs_group_change_owner() could
run on a dql_group that was never created, return -ENOENT, and trigger
a WARN during a netns move.

The only writer at the end of the series is veth_setup(). It runs from
alloc_netdev_mqs() through setup(dev), before register_netdevice(), so
none of the code in the series can hit this. dev->lltx and IFF_NO_QUEUE
follow the same unwritten convention of being set in setup().

Would it be worth noting in the @bql kernel-doc that the bit has to be
set before register_netdevice()?

> +
>  	if (dev->lltx || (dev->priv_flags & IFF_NO_QUEUE))
>  		return false;
>  
> -	return IS_ENABLED(CONFIG_BQL);
> +	return true;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208190531.72492-1-simon.schippers%40tu-dortmund.de
