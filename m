Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620159;
	b=ZYWOY7zkvjwuYvLl8LLZPzVfpJKeaqj4VUpNbV037xkwk46YXpmd5u5V9M+f/iGHFYYm
	 YK1jQqYLoAfgy6uGl74/cVz4Uc0zQ6adTJaKiac1HlvBZ8Mu1yXKMsR0yPvWmmVe5ZTBA
	 rQr2rugUWO0l+E4fQLRuG4GJDxzawNMcst/tu7k2YCCx+AizxZxLZdA32LmEcaBTk8fFT
	 GIpd+7XYwzK+c7PNVEqEvrV6+UoO2nQpnvyKXVvkaQEvK7NoRJF54+bQClyhbFtt9TWM/
	 T5iDYNLvekOadYN99sSDJtSvkHbBrkZGNzQCiPOhhVt2KS0xAls+Au16hcAB0osVTdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620159;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=tN1HM1KdASk4y8rwqHcT+yP1/StrGIk5ZlvxrZRdbBI=;
	b=ZfRTWioWfcu0IOq4KY3ULYo2Pmy/7j+cHvhBhLyCV96rHh5uDMKdUykA/4FoHIiAhdBp
	 Kr8QgVTX+C/oJsjk1xzI0O+HUMY16y7n6xWNoY3pjZjWLDagejVhLtTC5ATFklXXkpdFu
	 tD6L8h8/BlxepW+b8cRxQ9yE9Z7+rDnlE0+/I6gK3/sMNlWyiHPLciIpHDC+m1GCncQbf
	 qwVT6lWTITJ4gocrcf2GfNPokPywcTsh0n2HYjhlvQRzxh79o62U9iyuouW6N9xQ+6dRs
	 p2SZ+zAS9bpPiredmEQ+Zzn7CPYTIPCCiYSc2e4LtyypaHVVk9GVSncdVRZfuYqJTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaVoJso3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85583606A335;
	Wed, 30 Dec 2026 08:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaVoJso3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16DDB1F008B5;
	Wed, 30 Dec 2026 08:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620159;
	bh=tN1HM1KdASk4y8rwqHcT+yP1/StrGIk5ZlvxrZRdbBI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SaVoJso3CEC0urFXNQ4zw++BhScl59qAP5prtglSr8rgSeSbo6ELiV2UdCrjrn7Rs
	 WsuiHQLuPGcBVupXbAQ8TK68N1C87iuSmagq+BnWl4nP8jKdpYi8JIsVszqTvLBLFs
	 sJOIk/IB0F4qZZDihDUa0lqsfw3S3mztdeJ7/B/It+jnIuhwh3bdp3X7ObE83CXACM
	 2y+w4Z1C0rTTF/sWIM5EuzJjqMU18e1kOwQRN+FW4MKo/NV0Jc8xdduOm2ZnS2MKM0
	 9WiJswgxfq7eBWskj2urq/9frQHK3EeEK4wWODnkf5zoH2tGuL5tyRmgB9nzxr0Ek3
	 wtpYvPts1tIbA==
Content-Type: multipart/mixed; boundary="===============5142811237390025954=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <54bb453ff49f1f2531167aaf4bfdb42aecc2d715c375d720938d4f7107992f6d@mail.kernel.org>
In-Reply-To: <20261230075058.e221eceb261d1f51.tcx@cmss.chinamobile.com>
References: <20261230075058.e221eceb261d1f51.tcx@cmss.chinamobile.com>
Subject: Re: [PATCH bpf-next 2/3] bpftool: Add 'before' and 'after' to TCX attach
From: bot+bpf-ci@kernel.org
To: yanxia@cmss.chinamobile.com,bpf@vger.kernel.org,qmo@kernel.org,daniel@iogearbox.net
Cc: netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org,davem@davemloft.net,kuba@kernel.org,hawk@kernel.org,john.fastabend@gmail.com,sdf@fomichev.me,danieltimlee@gmail.com,gyutae.bae@navercorp.com,siwan.kim@navercorp.com,hi@tychen.cc,yana06070@163.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 08:42:36 +0000 (UTC)

--===============5142811237390025954==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpftool: Add 'before' and 'after' to TCX attach

TL;DR: Nit only: the new bash-completion code for TCX before/after could use
compgen -W like neighbouring cases. Not a bug.

> diff --git a/tools/bpf/bpftool/bash-completion/bpftool b/tools/bpf/bpftool/bash-completion/bpftool
> --- a/tools/bpf/bpftool/bash-completion/bpftool
> +++ b/tools/bpf/bpftool/bash-completion/bpftool

[ ... ]

> @@ -1155,7 +1155,11 @@ _bpftool()
>                          8)
>                              case ${words[3]} in
>                                  tcx_ingress|tcx_egress)
> -                                    _bpftool_once_attr 'prepend'
> +                                    local opt
> +                                    for opt in prepend before after; do
> +                                        [[ $opt == "$cur"* ]] &&
> +                                            COMPREPLY+=("$opt")
> +                                    done
>                                      ;;

[ ... ]

> +                        9|10)
> +                            [[ ${words[3]} == tcx_ingress ||
> +                               ${words[3]} == tcx_egress ]] || return 0
> +                            [[ ${words[8]} == before ||
> +                               ${words[8]} == after ]] || return 0
> +                            if [[ $cword -eq 9 ]]; then
> +                                [[ id == "$cur"* ]] && COMPREPLY=(id)

This isn't a bug, but could these two spots use compgen -W like the
neighbouring cases in the same net attach block?  For example:

    COMPREPLY+=( $( compgen -W 'prepend before after' -- "$cur" ) )

and:

    COMPREPLY=( $( compgen -W 'id' -- "$cur" ) )

That would make this block read like the rest of the file.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52709233923
--===============5142811237390025954==--
