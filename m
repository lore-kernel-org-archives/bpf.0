Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714470;
	b=KaOPG2/t6A+W/peajaNeceNynL5+rLABvV0pF+dZyHV9V5LVB0WBs5VNOFiLI7KEuQw/
	 g1L2HMcAXz7IkG80CJLiaTKn9OyslFxXzeUJntwq9sUgtpJX/H7k3DrWh3I6cd1tnVGc/
	 K3BOwbwj+jkO1x2TSHqKdDY02D2bVRbVhFcwIF52GlPCmpqappgyRNlmgPyaHd2rxx4JX
	 XmNtMKwJI9uVeS/kEyG9GAsKccX+3weLYavyk3H8HLJtArYVkPm1utlQBnQkZYdZj2KRw
	 BwhRPARE3ywGivKRr6Lw/odx8CaXJ4iQCS2cdUtskKOZlKCef+vx82jfSQrTdfiT8Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lw8FgmsCyWwpy5hP+i3hSP7WH4iJGwD4Ax1e06dwG6A=;
	b=qC4Tk0jNiJ9qLRVNDaLg0SdXMLtwIh0M/JUXrMK37zzIOzU9z1gdEJlWQT1FaBpT+XVp
	 ltJ2i7Vps3Vl4sqULodK28PBptwajLu+9t4gqRm0Lytx4Nynv7Su0FFqko07SZlhMTBdZ
	 s7nXqosVXLfBbd3igslSb584/A6yikboPcW/5z87ZOHvdVvuw+tHFa9FAlaP4MM275nS/
	 OumAbOkoFW0zX9vSVPA7xHD5euOEFWPS+rlWLkZ7Q8JkixT1cA7NJIb6uSPeHm2ZSuw6l
	 Kehc1tPTpKw2VM1TG1HBrl/DrOsSJEOnieXYKsuA3InXrwE7ZTNdmQuCN+oEY3HUkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmUydzod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8095F606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 07:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmUydzod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1C71F0092B;
	Tue,  8 Dec 2026 07:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714470;
	bh=lw8FgmsCyWwpy5hP+i3hSP7WH4iJGwD4Ax1e06dwG6A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DmUydzodt0aD/RV5pEE6zojXLuQXLW2s2VQXVzBkDPjfPjaaONfqhK0FcNLK3Aqol
	 6hM9D0aWuVaghR8LvAmANmAMrZIfle1cBpN9v0S5jalLcxMgJ17IHIynQhb7zQBrEo
	 Vo4mss/o1r/vQsSmQMivuit4D4qn4BQhXWhyXCcJfevWaWKJUabD7z9jYc8Uw65YpL
	 0XuE/fk6zsRvMXHDDNESW2IkdMesX8ruLXd1UQg+scI1dVjPtpxdqKbiE97iEDSsvS
	 X4IlMhtqKyqnmxE2/NnbP0Ls3DUwWw01XX8oSxBFbEXSXl0qwoB6QDc4hcxxyw6fSr
	 dA765D97dKpGw==
Message-ID: <sashiko-outbox-255914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] bpf, sockmap: Disable the stream parser
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261208070355.151149-1-jiayuan.chen@linux.dev>
References: <20261208070355.151149-1-jiayuan.chen@linux.dev>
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
Date: Tue, 08 Dec 2026 07:21:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: stale CONFIG_BPF_STREAM_PARSER=3Dy in hid selftest config and
  defconfigs
--

commit 1ae0bd7b09cf9397e80eaa30eca9d54b63182e5d
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf, sockmap: Disable the stream parser

This commit marks BPF_STREAM_PARSER as BROKEN in net/Kconfig and removes
stream parser tests and configuration from the BPF selftests.

> diff --git a/net/Kconfig b/net/Kconfig
> index 76ab44aa439a6..eebce224536c8 100644
> --- a/net/Kconfig
> +++ b/net/Kconfig
> @@ -362,6 +362,7 @@ config BPF_STREAM_PARSER
>  	depends on INET
>  	depends on BPF_SYSCALL
>  	depends on CGROUP_BPF
> +	depends on BROKEN
>  	select STREAM_PARSER
>  	select NET_SOCK_MSG
>  	help

[Severity: Low]
Should CONFIG_BPF_STREAM_PARSER=3Dy also be removed from
tools/testing/selftests/hid/config?

With BPF_STREAM_PARSER depending on BROKEN, merging the HID selftest
config via scripts/kconfig/merge_config.sh (for example through
tools/testing/selftests/hid/vmtest.sh) triggers a mismatch warning and
fails under strict mode (-s).

arch/loongarch/configs/loongson32_defconfig and
arch/loongarch/configs/loongson64_defconfig also still set
CONFIG_BPF_STREAM_PARSER=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208070355.1511=
49-1-jiayuan.chen@linux.dev?part=3D1
