Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421725;
	b=uv4BCyNz9PLtztBD4D7BRF8AgioPuRrJoCmfd+GDTT6UlWFbUNOxPHrWx/Loat5d/uvn
	 MIpued6pi7FFtIHjjm4CRG61dQyNgf2wTcA7H2aEFALeXVh4cjiI4k8ZIBh0OMqCgiPw6
	 yNOE+FLo1DcUXpowXgAP0OsquQCvLhK2Rz8nIQahITe2UsFV7W4Y/6s6mga3suxItQIl4
	 v37YGbaNTq1QK6T2j4/cOmYaer+DFWx0+MoDMrK5E9p/PG6w/h04yNps0VO+gJtJUDPWN
	 y1wzYXuUefAzvHAO1K55FuFW0fnAARgfuM7BR66hYwUQ2AWFZyYeBkfgb/jJfWdgpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SwAsaSVRjlK88/9VoNdxkBHVBJU+a6BddTx3c1OCg/4=;
	b=O05lDX3rGAHMnbSeVfRp5U/OKAkqAP7/iOhTMUjmdWd9+e4FLYGsru9ftyYAkqdVkFwl
	 /AJR4U1LZxz/LV66q/AvnAJ6HgYbQXha8X2/AKCgilwH+oGSDrpGQoOKUYXcyHf245vGA
	 DzYFrazSUtUinKC1BRRrb297VI+WgwzxEOIHo4m+9V1oNifc4q68qpFTGK/aj+BA591yY
	 j7DtOWCqMKdp2PJPsD5Q0TR4kINUAr7DmdCCNEEyNtj9LQf4/YgD5pnmI++IFsQwsbpuf
	 wN3w5ypnFvqQcbV5LaBFIVUahcH382WOW000WWB7b4UClXSNWBfTWPNynXkQLk1bsyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzEN9Npo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E748606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzEN9Npo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D60F51F00936;
	Wed, 16 Dec 2026 11:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421724;
	bh=SwAsaSVRjlK88/9VoNdxkBHVBJU+a6BddTx3c1OCg/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DzEN9Npo0owVP1j+lEVeIENdeu5kYEVVlGAuxiOD6uBXlnWYaro8FZ+ssGVHbgeKX
	 T/oYBAZ57SeE1rV6gGHo+js6usoOYbMCySReeMF2L7qD8NaROvRoJsAaQjUze75hvL
	 4fVGWOC2ufHS9821FWIrlJ9PrtltK58AEiVaQAdDwqFz6kHewNLUSqIrUb5hjYeZwf
	 kriUGI9W84PvxWay1rDiHKhkPzCuOzayirq8Xp0G+kkX/tKSSPZTxGPi0AJSZcplqy
	 j9+g3FZMsLeTQx7NpOW+0+WB8l05hphn/8TrL+gUt9bFxjjw8iIYqpRDmkmcvN+E59
	 fEeIqODcPOQVw==
Message-ID: <sashiko-outbox-272930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv2 bpf-next 4/6] bpftool: Show section of
 section-relative address location
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiri Olsa" <jolsa@kernel.org>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216114153.1076562-5-jolsa@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <20261216114153.1076562-5-jolsa@kernel.org>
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
Date: Wed, 16 Dec 2026 11:48:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpftool: btf_loc_param_str() emits +- for negative signed
  section addresses
--

commit 6cf8496b941d6f603b4c1838c2f0d43a42ecb190
Author: Jiri Olsa <jolsa@kernel.org>

bpftool: Show section of section-relative address location

This commit updates bpftool to include the ELF section name when
formatting section-relative BTF_KIND_LOC_PARAM addresses.

> diff --git a/tools/bpf/bpftool/btf.c b/tools/bpf/bpftool/btf.c
> index 71e8043c1ffc5..5104875831295 100644
> --- a/tools/bpf/bpftool/btf.c
> +++ b/tools/bpf/bpftool/btf.c

[ ... ]

> @@ -248,9 +253,11 @@ static void btf_loc_param_str(const struct btf_type =
*t, char *str, size_t sz)
>  	if (num[0])
>  		op =3D regs[0] ? (negative ? " - " : " + ") : negative ? "-" : "";
> =20
> -	snprintf(str, sz, "%s%s%s%s%s%s",
> +	snprintf(str, sz, "%s%s%s%s%s%s%s%s",
>  		 p->flags & BTF_LOC_PARAM_DEREF ? "*(" : "",
>  		 prefix,
> +		 sec,
> +		 sec[0] ? "+" : "",
>  		 regs,
>  		 op,
>  		 num,

[Severity: Low]
Can this emit "+-" when formatting a negative section-relative address?

btf_loc_param_check_meta() allows the flag combination
BTF_LOC_PARAM_CONST | BTF_LOC_PARAM_ADDR | BTF_LOC_PARAM_SIGNED.  When
such an entry has a section name and a negative value, op becomes "-"
while sec[0] still appends "+", producing output like
"address .data+-0x10" instead of "address .data-0x10".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216114153.1076=
562-5-jolsa@kernel.org?part=3D1
