Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907503;
	b=q13se71J1dyN34aeph9ZbgZG3ddz/BPGH4qQpuJPWvTuO4a32ZIFB1LYdPgcEhPrrelz
	 8Fm4WNYUukLdtk4lmATexw/72o5onPgqD3af9JIpxukfTrcWds8IlqbUbrJvK9ou/VcaV
	 thOqPRfZuYQSNIaQd5yO9Dptvg4yXJWyFxdN2fkJ4cNfT1TSNdG7GRcC5WOhwEtqcWp5u
	 tvUFAc7CFc0MbEhhSRWVsm0v5Nwv7gBo9SskNRdJV2lZcjPsHI1M+yO0lmiCL1MQea6+v
	 LnawDyQCq1AgaCm6l1d7tnI0xx0pHkJdkweAACamHYoO9i8y5eiki556mrPoyq80MAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
	b=oxw88DT1kh/vELUnZCrQggs8Ge4u8D8FUvXszt2cZroP9bdvoOXH5Y3p0xTi38acBdCS
	 sHVctwrPMJUXY3sM6xLNbiPPpQd/WZIPSNpAn+dAiqsdwpGNJs6nE98xCDZhCVQTb8ilw
	 uGhQw6lpnZpSImPKkgZklQ0Cb41p0fjbTqtV9qpv4eqr4iIsOAt1xVUX7foE88DgarrXt
	 ZsZji96M2cL16a1P7Iex2IxDkeGfB91QRreD1prM8yTlTQ42LGtx5WWjqUMXfEsauq/Ja
	 uSWneWXXeq4l+1Ul3R1Qx1PJJYgdeBXdZ5IOWI8ynuSpVm6HojXtR7mtE5zaRvb8PtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60101606A336
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60101606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXhc6T4y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so6160945e9.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907502; x=1797512302; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=PXhc6T4yHp7O1/ElmaOdodOgXlDFuYq4lyz+u10j3mRzfGabAKmWcVwwOX68/jMyDX
         1MtOy+7Wp2K4mue3sA1pXdQgodx4RuXBfBaLkBxK+AeMktUeE1fSOcmNGxCz2IXBUeOY
         CqT9jXTEWTuH7gNRt2hFQ5egMtt4oE4IRPtO0g/KpTRcBoJQS9p4btjLowycxv7GSonb
         98mhmBAuw7PnCs3hEGgskzPIx6YtPGdlpTAkA0RmgyMHcm/wDX5XPhyhOcJSJeyl9HM2
         vi+bFY26o3MzU+dYA5EtNLwzPNTl9EMg6xogtgkV1FMbYdDaB6I5otO4Ot8o0yWGEAtb
         FxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907502; x=1797512302;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11ghDIP5Tfhhq9Xs5Sh54PaRX15SH+FsB11okgU5z14=;
        b=EQIQHH5YHlh3cIPWwXTxqNyHD36DNZYtGoOJRH9VXAynGOQIPqDugotD/Np3q3WS/S
         bJdD5tB5qwewqtNKs9W9Pg0Eaq3OKaUarD1DM5tnEJ0FpgBEfsNkF/jeTgdZKwN9L1Ts
         r7/45eQ3ZJ29XAoWJ1uWVdJEVfKbkgHOtwAXzwLW3QYUpzRMCVRw4M7Fy8z3YnRGv4Pc
         fOxgBHSWJk8reTqgwGBlm42x3FeKmbUp+56OfjDQ6QesnEAluO0tD0IRkjdDOSTI94gC
         9xUkAab1Pq6B0ISlb8XTl6qMSHXPwz+RW3+vLhqALRwz2rvNz+uT3AV0OCIUJkwPB+a5
         3MWQ==
X-Forwarded-Encrypted: i=1; AL+hErG+Exwe59PRQSukOPvQioMuMTsAJq840s42SDlqCSQgEDBXuRgmduqqk0sJvGMrc5gg6I4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FYvJwjkGeipdIqc8n6YY9LSFb9My3TlZmhlrHJR19QkT49oQk
	CkcUNo49OmLPFLj2rRhUim0UbrmxdiqZC+lQC6ZfldLlCWgo9DmXqYBb
X-Gm-Gg: AZFdTZetRi1De3WizPR4adT7VPX33MbNm5HA5ycbtJHNJp81aVU9L3Z/+pmeAw7FK1d
	LUNu7pmEzs9q38V6au8dSVEVhAvh0xIrPG6VcXfrr9Z8/uzXpE3JxyA3FAAjzhiqhZAdZw2Uo69
	35E1FdgWz3guyzvrd7UsHHjnDo9z6R+2a+uyjDMNKEog2xRDbuAPl5/Bj0I8Qn3AWb4t1FmbEAv
	HoFqSSANzgUmOqcioaimT3J3SxrEZ2RWekxLkyMsUq+9UAVA4c6EpWLMa+htNdKlsn+y4MC4SH8
	MoVbrHSeYHG/1iEsZPa/YHicqNis+CiWlM09Noh/FovvDdYItKMj37XefXkVMhh1QFgb46PGbEn
	dlp9NPasHtGxDsnTLvn9f1qqBRwIwIeBw/TzEuJsIwM/I17bs8N27sRidv2yWFP2IA5YAU5/2uE
	JJspFEjicAbhA+SVLXTQAHDu++4NxBjceBra3MkKTcjQtJGJzVAnC49gCQgNAltbDcH287LWb3F
	2UdVxSTWmFULWg7TkHBjpVxqYde/QemlgpGP4y1Vp3lLqL9BeQUuOU1LljrCAB7NqRtDjY+fy8A
	cbPPzGhKFfsVWa2HcjOYcxo=
X-Received: by 2002:a05:600c:8115:b0:4bc:2553:87ab with SMTP id 5b1f17b1804b1-4bc25538924mr2161805e9.17.1796907501492;
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm49842725e9.4.2026.12.10.04.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:58:21 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 13:58:18 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 05/31] bpf: Add bpf_get_btf_vmlinux_inline
 function
Message-ID: <axqh6hdC4QJEtOyh@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-6-jolsa@kernel.org>
 <DNAPYFJQ1J08.3UN9PFKUN2OBX@gmail.com>
 <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4e129edb-089f-45d9-8108-27ce52313b83@kernel.org>

On Wed, Dec 09, 2026 at 08:12:53AM +0000, Alan Maguire wrote:
> On 12/3/26 1:50 AM, Alexei Starovoitov wrote:
> > On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> >> +	env->log.level = BPF_LOG_KERNEL;
> >> +	btf = btf_parse_split(env, "vmlinux.inline", data,
> >> +			      data_size, vmlinux_btf);
> > 
> > btf_parse_split() does kvmemdup().
> > That's a 2nd copy of vmlinux.inline and it's never freed.
> > It was 9.2 Mbytes in Alan's numbers.
> > The original stays in memory for both =y and =m.
> > can we parse it in place like btf_parse_base() does ?
> 
> I think we could in the case that CONFIG_BTF_VMLINUX_INLINE=y,
> but since the .BTF.inline section is not SHF_ALLOC we need
> the copy for vmlinux.inline delivered as a module. Similar
> to module inline info, where we also need to make a copy
> due to relocation of BTF ids.

fyi I plan to try to do it all in user space first, as we discussed
in the other thread, and let's see how bad it is, I guess we can
revisit this later

thanks,
jirka
