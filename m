Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030712;
	b=ayLyEyanOSKvOr1hrgJAgqtB0hyesWcBEkEwhdz2lyPR5REkE509CuinjefFXHVSMEwp
	 SEuKVvI75hn6cLlZXJIqezqx+xf+Oeo1FP+zXNDV5i35490WmXv7fB8RIB++iI7Wweizr
	 jIRUPnjoKib74qV+3CL690FlOXd1b0AOjUq73vDqvnWZZjbwXNCSAeSky216AETaO8pFC
	 yubMxJ+yN2jc2SaIxAyhMSwKujENyQ1PQaeJvv2cy0NyaFRuFHHsZ0YM2UAs/PovXnZ+G
	 qgQwzwBqFr9pkdNO/u2awBh2VFkuj2qrfoYu6u6BMn41B7NUPcxSNBV4mguZo60Cn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030712;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z3+FAN6sqVK7r13pkPSvO27gun1PUaSCgGJvU2+1Y54=;
	b=qUvTW0bND0geJTxwWSWUJcxJKpulN3CKt1c6MmVnIcxhl2x6x7snGL/9RbK2dklmPUCs
	 gUY/MN4MV/O/3W9Uthv+W0oZ+MtVIb1T0hdVHEOzNjqU0utzXsi7Z2Dx5cc/5Ppe7g4X/
	 wkwg9tLn8p4b8yw0x0RQWa7oEKNhROyRsRdw3YusyWDnImPSWxtiOb85oDfhfM9FfJNes
	 HGypvNLFQeVvonWeC8U9w5z/wN8gSvpu0A9WqFX6rpZTyBoh+xfZhXDESmmjQfDCcklnZ
	 iLIi6gvd9CWn7LsjAN/mytr9uk7/sJ0evXhS6tnrbMGKETYOZS/h7vQsjqmX3jc5d0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIGGsUIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AD9606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 09:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIGGsUIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5103D1F00924;
	Mon, 30 Nov 2026 09:25:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030711;
	bh=Z3+FAN6sqVK7r13pkPSvO27gun1PUaSCgGJvU2+1Y54=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MIGGsUIRnE9WfjI5pDma5Ay0uGvr05VPQGGST1Dj7ikT+VG2SPLy/LXewVeufTxu8
	 w/uTqtIoehrJOGd1ViGF8mRKh2PmgQ/bnEG9ayJ0Og4MJVhdUIyTTcfgfart/34oNf
	 8x5MDILtEC3OvXYeZtHzkGEAtRCWnqjqwBP9qkjg2y9+frBNkS5vhP57z2K8iSUpP5
	 bMbebTcX54M7IYZTK8QMhdx46qXKyfd+ihSk2hTLncb3XJR1kf+5Ohk4wc/DkotUDJ
	 ZfmZDND5DmUZ1KdSHZ2UWlj7Ba0zntXOl8eJFsnG3We3gZxd3iBS/U/oqM1/cMk1q3
	 xDgz6N0IkdrJg==
Message-ID: <229f43f9-e317-4fc8-91ad-a4d33f4f118f@kernel.org>
Date: Mon, 30 Nov 2026 09:25:05 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 bpf-next 0/5] libbpf, bpf: Utilize CO-RE for BPF
 program parameter presence, ordering
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: daniel@iogearbox.net, andrii@kernel.org,
 andrey.grodzovsky@crowdstrike.com, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, mason@kernel.org, bpf@vger.kernel.org
References: <20261125165845.45806-1-almagui@kernel.org>
 <CAEf4BzbkrVyCSW1aRCo_s=2pxK7NRfUnznk21CY4-txqveRcnQ@mail.gmail.com>
 <21d38d84-0520-4fd2-ad98-04253d0405f2@kernel.org>
 <DN6EFMGS13UD.3T3JBJD0ZBLWQ@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <DN6EFMGS13UD.3T3JBJD0ZBLWQ@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/27/26 11:57 PM, Alexei Starovoitov wrote:
> On Thu, Nov 26, 2026 at 08:41 AM Alan Maguire <almagui@kernel.org> wrote:
>> I couldn't find an LLVM issue for this problem specifically, but
>> looks like [1] describes things from the gcc side.
> 
> Ihor fixed the combination in this PR:
> https://github.com/llvm/llvm-project/pull/234280
> clang 18 to 23 crash on bpf_core_field_exists(ctx->arg) when the struct
> has preserve_static_offset.
> 
> I recall we discussed making both args work in LLVM, but I don't
> recall whether anyone started working on it.

Thanks; I couldn't find any issues that matched, so just in case I
filed a new issue [1] so we don't lose track of it.

[1] https://github.com/llvm/llvm-project/issues/247105
