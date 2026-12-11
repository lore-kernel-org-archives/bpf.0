Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021085;
	b=kiXza3WmqvQDjX0hPnkvA93UkQP1eXXXNJq6b45WadKmd/jppczKrJ/WBOT9tNB6TJry
	 HpnJ3Kn6wCZHu4D+RRMlZ1mQruGj+Z+QulP1WPqA8B8NoIge/DpjZbyHFf1Rz4or0fGyL
	 B+mMGCPyk69zk2WueT03YZzAuupumJIUdAtJmc8F379dtL+CFHpK8AusLbgukMprFZGXr
	 9w8zSr4a8bSxZB5cK2lW1gvpKPfoUE/wTebYaRFySCAzfGOcK17+LsiLyy8Lpu+iW/sLn
	 d1pfvFya1q7Lkd/akdCKqP5QIt/3Cm/QaETZRJnSUoPxjkXJJdXPzam31Bc7g66OiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/wmzNzA3xApcy1M6EXe+L0PZdjDZRaM6XRYZ6yRtBuE=;
	b=dhI1T9fMCkkMjk8uIuR9V2J5vzjjZDZ60QQ27Vypjwm/SkKNeAT4iryUolUX9NzEJo1F
	 f/gBpvhtiiBhcWHxgo75kKy2TmW5OFISm10FOIVr2M8KumNxkYzQesgRlDk3aUG03QFZ8
	 I6h4avFOBaIY98FOI6w8p7Y9qi7KQAHXYWscoqHTgmBzL5cw7WyqD5HmXGZihMUFNNIm8
	 BR9wHUzkj7WARZ+Jch0Nvvjfe8GaVH9k23XkcQA3JdeWz171+SpkDgdlr7EwHYIAzsLZ+
	 +o+pp/E+ydAjMnF/3cFI1Le2gh/l9rW4H6wXcGiao6gP0N1noZX1oBSFxuX4CzfwWbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGE8Buou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38A3606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGE8Buou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C291F01562;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021085;
	bh=/wmzNzA3xApcy1M6EXe+L0PZdjDZRaM6XRYZ6yRtBuE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OGE8BuouAZykelXvqE31GNvXMv2cZzCHbIiBvGfY6BQeyUwHhPKtt7PnvJFEfYr3X
	 9Mbp4rAxH2g9Eyd8+sf45FR+OraM3RRvbVmz6gmaIglihGjyrXpRFRSzway+htObUU
	 JgTkHqh6VIvLM7AO4GUT/Lj2kdxvCoqbqi+fidSU6xat6LQXKyx1mpnSVQlCXrmHKG
	 5QYo57Eznuln/Av9o8Z4MOQmSNc2OuCu5qE/HhaIEBh/ub+7zsETeOZNbwgHhmWPhu
	 JcBMFloX99sN9jN+lpy9timl7oB2EQmenzjRiLKLiKf5qgS69KTY2plES1NWS8LkmU
	 Im1hEo5QwJ/kA==
Message-ID: <sashiko-outbox-264534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 06/13] bpf, tcx: Set tx_extra_headroom from
 a decl tag on egress programs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyi Gao" <tianyi@cloudflare.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
 <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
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
Date: Fri, 11 Dec 2026 20:31:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: bpf_find_tx_extra_headroom() accepts trailing newline via
  kstrtou16()
--

commit e630014e09c0d4f1719aaec4b26af20d40b3c57e
Author: Tianyi Gao <tianyi@cloudflare.com>

bpf, tcx: Set tx_extra_headroom from a decl tag on egress programs

This commit parses a "tx_extra_headroom:<bytes>" BTF decl tag on a BPF
program's main function during verification and updates the device's
tx_extra_headroom when programs are attached, detached, or replaced on
tcx egress.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> index 85fec1f389277..44cf8cf1fd281 100644
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c
> @@ -2684,6 +2684,36 @@ static int add_subprog(struct bpf_verifier_env *en=
v, int off)
>  	return i;
>  }
> =20
> +static int bpf_find_tx_extra_headroom(struct bpf_verifier_env *env)
> +{
> +	struct bpf_prog_aux *aux =3D env->prog->aux;
> +	const struct btf_type *t;
> +	const char *value;
> +	u16 headroom;
> +	int ret;
> +
> +	if (!aux->func_info_cnt)
> +		return 0;
> +	t =3D btf_type_by_id(aux->btf, aux->func_info[0].type_id);
> +	value =3D btf_find_decl_tag_value(aux->btf, t, -1, "tx_extra_headroom:"=
);
> +	if (IS_ERR(value)) {
> +		ret =3D PTR_ERR(value);
> +		if (ret =3D=3D -ENOENT)
> +			ret =3D 0;
> +		else if (ret =3D=3D -EEXIST)
> +			verbose(env,
> +				"multiple tx_extra_headroom tags for main subprog\n");
> +		return ret;
> +	}
> +	if (!isdigit(*value) || kstrtou16(value, 10, &headroom) ||
> +	    headroom > NETDEV_TX_EXTRA_HEADROOM_MAX) {
> +		verbose(env, "invalid tx_extra_headroom tag '%s'\n", value);
> +		return -EINVAL;
> +	}

[Severity: Low]
Can bpf_find_tx_extra_headroom() accept a trailing newline in the tag
value, such as "tx_extra_headroom:64\n"?

The !isdigit(*value) check rejects leading non-digits like '+', but
kstrtou16() -> kstrtoull() -> _kstrtoull() still consumes a single
trailing '\n' before '\0', and btf_decl_tag_check_meta() does not forbid
newlines in decl_tag strings.  Accepting a trailing newline widens the
UAPI tag syntax beyond pure decimal digits and could make tightening it
later harder without risking userspace regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796916434.gi=
t.tianyi@cloudflare.com?part=3D6
