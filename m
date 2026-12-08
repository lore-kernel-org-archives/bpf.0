Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762127;
	b=VMzIotgo7/eSYANfVHjQs6RXEpt+jPrBaumZgVWj/PjF0cLmfIYTaCXsWJIlwgT7jJrf
	 bs2EIp7MO9ZJMLFeI7vzKimw6nrgR2Ljj8KEjmtm/1cmR5yfMielRuKaKgZ/296jZWUij
	 dsVA8KbKLzU+bgn1LKKBg+C9tM2wU6IJC7gji/vw+SknFHDW+bSidyFMH0Lo7juWwRvv+
	 ZfXs/26XhWWuMs9AR0XC2q+AVHubSMlgWYOo1XbqX8MrSXXrFcvEWPvLu2EalOXPUvERq
	 U3HNhuguQR34vkPU+4Ohojkc0OwKsmOqy+o88m8ik9yGbezMg+BjnltPqpv4nN14P6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M8O1aKztgkEQYHKURN0xRi4ZU8hiQ6m/TpJmsDc0btI=;
	b=NQiHt17edCwBmWX3Kthftehu2o2fPfADOooarHN/3POGzSNUV5r+F6EMyWV5V80W09OZ
	 kXMtgk27/hhgDwYfcXW1qngKTN3wV89WomhxArzv/1J6uhHp3EZyDLREURw6ocjFjyShj
	 oL73OKVedJxuaJ3ArNbidwMJrbEka1prfe+wy6wAdKUIzKA7wKW75swR8fk0SCpsmN7+j
	 6jpW+57+XAdYQnPbsEFBl4YxyQyAhYvsxuODtRuV7AaZS2oRCyR9jpuMfnrym01pIk602
	 OEOXkFR0DuiDbKJrD3Zin5H0wf9j50E7lHgmXQ7CHxMuDWiBq5UBuCwNBk8F7pu5yUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxmwhn6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15B1606A697
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qxmwhn6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793341F00A17;
	Tue,  8 Dec 2026 20:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762126;
	bh=M8O1aKztgkEQYHKURN0xRi4ZU8hiQ6m/TpJmsDc0btI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qxmwhn6ogGwCGHQaj4i81Mg5kkcQn1AsQ8nV7i44ubTcELvGppDAn8PNB6MZcSNxE
	 1GFYxFUmeqBgoaFS9nd9ZEWielO1iqJMQgPCdXvdQkwrX3DGddvoFl7ZVilblgW2MN
	 Tm+DRrDwTVZY8qfJk7nQ4exVSIf3e73twSTItNtWXtuk84iByLRnDwSKv6+J6yx+4/
	 7izUtEjye96Zdq4pgXcUsnitzxMGOJozCfeIKwoRdz7TiXki77Z1Cski3RPEeIyn4l
	 NJDlqoku0Se1XCTtpLWq/L1FBpmoMtO+Pk/4/m7i6OfKfmOkkiTdOBLOVvHjlTCWlP
	 AxHOhOkCAlTEA==
Message-ID: <sashiko-outbox-257425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 1/2] ipv6: Honor throw routes in fib6_lookup()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathew Kastrama" <mathewkastrama@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207203438.433842-2-mathewkastrama@gmail.com>
References: <20261207203438.433842-1-mathewkastrama@gmail.com>
 <20261207203438.433842-2-mathewkastrama@gmail.com>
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
Date: Tue, 08 Dec 2026 20:35:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ipv6: fib6_lookup() ignores RTN_THROW without custom FIB
  rules
- [Low] ipv6: Fixes tag cites nft_fib_ipv6 switch instead of
  fib6_lookup()
--

commit 227a1c8ab4cfaeb46a32559350a16bd2288478e1
Author: Mathew Kastrama <mathewkastrama@gmail.com>

> ipv6: Honor throw routes in fib6_lookup()
>
> When custom FIB rules are configured, fib6_lookup() performs the lookup
> via fib6_rule_action_alt(), which takes any result of
> fib6_table_lookup() other than fib6_null_entry as final. A throw route
> is returned like other reject routes, with RTF_REJECT set and fib6_type
> RTN_THROW, so the rule walk stops at the table holding the throw route
> and the caller sees a reject result.
>
> ip6_route_output() and IPv4 continue with the next rule instead: there
> the throw route yields -EAGAIN (fib6_prop[] and fib_props[] for
> RTN_THROW), which fib_rules_lookup() treats as "try the next rule".
>
> Since commit 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to
> fib6_lookup") the nftables FIB expression uses fib6_lookup(), so a
> reverse path filter such as
>
>   fib saddr . mark . iif oif exists accept
>
> drops IPv6 packets whose source address is covered by a throw route in
> a table consulted by an earlier rule, while "ip -6 route get" and the
> IPv4 equivalent resolve it through the next rule. Tailscale with an
> exit node installs exactly this: a default route via tailscale0 plus
> throw routes for local prefixes in table 52, looked up by rule 5270.
> Replies from a local TUN or container subnet are then dropped by the
> NixOS firewall, which uses the rule above.
>
> Return -EAGAIN for throw routes, as for fib6_null_entry, so the lookup
> continues with the next rule.
>
> bpf_fib_lookup() calls fib6_lookup() too and, by code inspection,
> returns BPF_FIB_LKUP_RET_NOT_FWDED for such destinations; this was
> not tested.
>
> The bug was analysed and the patch drafted with an AI coding assistant
> (Claude, Anthropic); the submitter reviewed it.
>
> Fixes: 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to fib6_lookup")
> Link: https://github.com/projectcalico/calico/issues/14122
> Signed-off-by: Mathew Kastrama <mathewkastrama@gmail.com>

[Severity: Low]
Should the Fixes tag cite 138118ec96cb ("net/ipv6: Add fib6_lookup")
instead of 1c32b24c234b ("netfilter: nft_fib_ipv6: switch to fib6_lookup")?

fib6_rule_action_alt() has ignored RTN_THROW since it was added.  Citing
the netfilter commit limits automated stable backporting and misses older
LTS trees where other fib6_lookup() callers such as bpf_ipv6_fib_lookup()
and ip6_route_check_nh() are already affected.

> diff --git a/net/ipv6/fib6_rules.c b/net/ipv6/fib6_rules.c
> index 7efb0515b5c8b..8055a95356e2f 100644
> --- a/net/ipv6/fib6_rules.c
> +++ b/net/ipv6/fib6_rules.c
> @@ -191,7 +191,8 @@ static int fib6_rule_action_alt(struct fib_rule *rule=
, struct flowi *flp,
> =20
>  	oif =3D (int *)arg->lookup_data;
>  	err =3D fib6_table_lookup(net, table, *oif, flp6, res, flags);
> -	if (!err && res->f6i !=3D net->ipv6.fib6_null_entry)
> +	if (!err && res->f6i !=3D net->ipv6.fib6_null_entry &&
> +	    res->fib6_type !=3D RTN_THROW)
>  		err =3D fib6_rule_saddr(net, rule, flags, flp6,
>  				      res->nh->fib_nh_dev);
>  	else

[Severity: Medium]
Does fib6_lookup() still ignore RTN_THROW when no custom FIB rules are
configured?

fib6_rule_action_alt() is only used when net->ipv6.fib6_has_custom_rules is
set.  Without custom rules, fib6_lookup() takes the fast path:

net/ipv6/fib6_rules.c:fib6_lookup() {
	...
	} else {
		err =3D fib6_table_lookup(net, net->ipv6.fib6_local_tbl, oif,
					fl6, res, flags);
		if (err || res->f6i =3D=3D net->ipv6.fib6_null_entry)
			err =3D fib6_table_lookup(net, net->ipv6.fib6_main_tbl,
						oif, fl6, res, flags);
	}

When a throw route is installed in table local (for example, to exclude a
subprefix from a broader local prefix), fib6_lookup() stops at
fib6_local_tbl instead of falling through to fib6_main_tbl, unlike
fib6_rule_lookup() which checks rt->dst.error !=3D -EAGAIN.

A throw route in fib6_main_tbl also returns 0 with RTN_THROW instead of
-ESRCH in both this fast path and net/ipv6/ip6_fib.c:fib6_lookup() when
CONFIG_IPV6_MULTIPLE_TABLES is disabled.  That makes __nft_fib6_eval_type()
return RTN_THROW instead of RTN_UNREACHABLE whenever no custom rule exists.

Should the fast path fall through to fib6_main_tbl on RTN_THROW, and should
both it and net/ipv6/ip6_fib.c:fib6_lookup() return -ESRCH when
fib6_main_tbl matches RTN_THROW?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203438.4338=
42-1-mathewkastrama@gmail.com?part=3D1
