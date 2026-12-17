Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501022;
	b=dDr6Btxbghe22TAfY/GIv8Lo5SRhtHu1rpTZ+uQSYEcZ8//OHBEa1q/D0knz0t+9mqno
	 WIlNsb7tItTurvjf47fAGEBRoQlv1Bsrj5WO8DCLjN4bHk0khRnl5fAoNF14CPQeU4b86
	 5OUJOc/fB/U5ooXgTj6S5wCvG0cXTgJyD6UMS5GCL68gTqNfeDBVYmv30492dhMovAjFd
	 46sut32XcPCFGsq8qnAup2an6NsRwSuqWtPQH7I2xDk1Fi16Wr+zAmA47OZ3X7tTh4kWy
	 r7bK9tQAN7MmlbifWLSmPhC+hjTW+Z+vPlhULh+zYWbIK29Mm528bdtqNV58z0IArhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eoOZLiVADPshv55c3hiTKl5Q2IgivItmJnZnlPrPP00=;
	b=Ibd0ARH4SPEoL5cKF21R8UU0gJa/7FRHAZKhIMyaSknTyiEbEgWpy5nparQQKNv+mrd8
	 lvRyDbaWCjWTAuh2ZeWVNa+/aM+g/OD7PpT7YxPv/K1X3QElLOFVaIQc2NQ7hwVFECwfP
	 N5VvRlZ3houJaLp05oTpykYEA6W7DhKnrBXmb4MDnVh1l+aqp2u21TXcZm6als9ZdOZpa
	 QwqWTyOeNjBNnVwCctI/oRtcGHTanZiwO1iz9dRvEMwvageVHYLG/88Ji6vIMDQMyXJRh
	 pXWnXKQ0hXu2LnZbQYlx+WqgErtniueCWJAIw7wL0udqTKs9n5TCeaJeCfZ0nNhaGZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQhEqZV0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E65606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQhEqZV0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec2361c706so246603f8f.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501020; x=1798105820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoOZLiVADPshv55c3hiTKl5Q2IgivItmJnZnlPrPP00=;
        b=jQhEqZV0Z7YpqNRsCSgB84WZbjjsc9W2Z+SHHb+I2/dLeY+4GI9I9sGmltL70NZHqL
         veuySH+wTJBvxPtEP+IBNEW9CJ6xHF5I9JYQNhlAcezFIJVMFBRjLepRmS73RwGQkTdJ
         ed2nzaiqfjPOy4FOj4Z/btbIGHy88qduohgHo+/kPcTJFT+fhHxQ+Qt662s/2gZZekiQ
         3gmjnW+l68ZQf1wHqCEZ0UuBXQcyAKuWuqM8cCn+PikG/dgRYLhglJha39r5z5rPinUg
         oeezGSZxF64YEZO6Y9bN30B32ksRKAzY3zh9J3BYSp+00dyPkMG4ZWxrtRpkEY2yKFaL
         pG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501020; x=1798105820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eoOZLiVADPshv55c3hiTKl5Q2IgivItmJnZnlPrPP00=;
        b=ZMu34ae2Ti787XfKjVyaemwk2hzbdLMiVijXLrcfo9cRTGF6mu/3V3MvErDDMKIeSI
         TK/Gu6NkT6f7j/MhajKo4qZ4Mu7oSNeSlsdY5I9MGNI8ruEyoo4H9XzVeaRv+wIwFamC
         AHNwkNulAdB7jVbc1i7sbEnWyn/E4KZ8VIK4Gv62b1gbkESSi5Qrqw1Jobqb4BGCWNyQ
         LydLxvgImb2SR6rZE5+sHEGXO4I4NHj3nRzOm6tHRCdpUGi+l4Lu63IZWEK3kxEoOlEq
         WuaysdKeOEgJw53LoXT/LK0JSutnRtIVik8QXKI+w51y2rS4BARGJcr5iZQ9mqMeSFIv
         elXA==
X-Forwarded-Encrypted: i=1; AL+hErGn11x0bLoYLnyYkRQ2lE8Eo/5mgNb9gM4x8UoglCvXrUvfQ+dTPLr5DoD0/wsJxQjo2VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhLdv1G6dw4ApZpMyFIIzCSiQ6Wd7jBAW2Uv6LODBpOPlUBmnY
	YFdOOWSVSOONj0is5V+GEF6HQrH1CA1adw0I023u/reGeTe1zTGBikcE
X-Gm-Gg: AZFdTZc1/Vabc3VTfZr3ljhUXrEuaL1CWfsVMlKUzHMVDMPe0BtspYuvrtL+MFO/ZFq
	igpnSiAzNoELYgbIS5aHIc/cxsSkxmQATIaIhvMvUm7xFyVF+zN7XnVB/jvFhhJCecmZPF3CiUD
	vjt9W23SrUdIxyMb2n1p45urfClPEoP+YgbkOhUkbwUn63GEqZMsZY8AyN0wDiSnPaZbVR7mwpn
	KBM9vV0mi6WkOyHGnmFQRnS6tHPnX/M3PdrGkpRl1dgK9f+R43QmcPtkKoDsTZoewgSCidd+/Lw
	E0PCuFff1LV2qSXSvr3eTFNDKzfR4/ezRzOcvt+45RM9dktaM2wuizILId/qSKDzYxdqBb7BqBa
	fLjKpjfOFTIrWP/iGy4SUduTI0OGLOk4Pz9PODlajSfIuwmJDu/0VNnvHK9wcVo7gp1aOMDkhMK
	/2DzwC+0nqlxN5PLDM2FfYQlKJTOY6+u+JJXP9SGVo9rHD0Rcn+b1aasNoRCXPB4Kf2SOb5VeQn
	Brj06qncs+yMT74rjetJWH7Fp0ILK37F40WT00XPQ/F0mP/x1mrMz2X8LWkU0KPXbhjHHh/lN7Y
	mBTZFS+UAIm4t2F8YB5qMmtRuYwAmIH/fiun0XMYuMOxAn+2LoyHuQJ5qr9yqLks3+Eq9RYnPVT
	e2EtoaWoX3Jitsp5jzk1qIbtz6BboHZ1VIz+YVsWBf0bBLoUCub9Aruo=
X-Received: by 2002:a05:6000:1813:b0:4a6:b87:d77f with SMTP id ffacd0b85a97d-4ec1cb1658bmr2159189f8f.12.1797501020323;
        Thu, 17 Dec 2026 01:50:20 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:b770:388e:dc46:de13? ([2a02:8109:a307:d900:b770:388e:dc46:de13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c673sm10972169f8f.26.2026.12.17.01.50.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:50:19 -0800 (PST)
Message-ID: <1a91fbdb-915b-46d9-82bb-67c0381b604b@gmail.com>
Date: Thu, 17 Dec 2026 09:50:18 +0000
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
Subject: Re: [PATCH bpf-next v2 0/4] libbpf: Fix feature detection with a
 narrow BPF token
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, kernel-team@meta.com,
 eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
References: <20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com>
 <DNMP1WNCSEFE.1BKXS031PQJPO@gmail.com>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <DNMP1WNCSEFE.1BKXS031PQJPO@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/17/26 3:39 AM, Alexei Starovoitov wrote:
> On Wed, Dec 16, 2026 at 04:21 AM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
>> Patch 1 adds per-CPU data, fd_array and arena features to enum
>> bpf_features of the kernel BTF. With patch 2, libbpf does not probe the
>> features that are older than BPF tokens. With patch 3, libbpf looks for
>> a feature in enum bpf_features if its probe fails with -EPERM. Patch 4
>> adds selftests.
> 
> Patch 3 is quite heavy, and it helps only the kernels with patch 1.
> 7.3 and 7.4 have per-CPU data, but skb_percpu from patch 4 still
> doesn't load there:
> 
>   feat_probe_token(FEAT_PERCPU_DATA)
>     probe_kern_percpu_data()     token denies SOCKET_FILTER, -EPERM
>     feat_in_kern_enum()          no BPF_FEAT_PERCPU_DATA in BTF, false
>   map->autocreate = false        no .percpu
> 
> can we drop the enum ?
> 
> For fd_array_cnt -EPERM is the answer. bpf_prog_load() in the kernel
> checks the attr before the token:
> 
>   CHECK_ATTR(BPF_PROG_LOAD)      unknown fd_array_cnt, -EINVAL
>   bpf_token_capable()            known fd_array_cnt, -EPERM
> 
> Per-CPU data doesn't need a probe prog. array_map_check_btf() takes
> DATASEC for PERCPU_ARRAY only since
> commit 6e61f4f8b043 ("bpf: Introduce global percpu data").
> 
> The first kernel where libbpf finds the feature after -EPERM:
> 
>   feature                      added in  series  diff below
>   ---------------------------  --------  ------  ----------
>   FEAT_FD_ARRAY_CNT            6.14      7.5     6.14
>   FEAT_PERCPU_DATA             7.3       7.5     7.3
>   FEAT_LDIMM64_FULL_RANGE_OFF  7.0       7.5     none
>   FEAT_EXCL_MAP_FD_ARRAY_CNT   7.4       7.5     none
> 
> libbpf has a fallback for the last two.
> Like the enum, the map probe doesn't check the JIT.
> 
> Then no need for the kernel change, kern_enum, feat_in_kern_enum()
> and its cache. Pls respin patches 2 and 4 with something like below.
> I compiled it, but didn't run it:
> 
> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index adb5d2e..20f2856 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c
> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>  	prog_opts.fd_array = &map;
>  	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
>  	close(map);
> +	/* The kernel rejects an unknown attribute before it checks the token */
> +	if (token_fd && ret == -EPERM)
> +		return 1;
>  	return probe_fd(ret);
>  }
>  
> @@ -696,6 +699,27 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
>  	return probe_sys_bpf_ext();
>  }
>  
> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with percpu data */
> +static int probe_percpu_datasec(struct bpf_map_create_opts *opts)
> +{
> +	static const char strs[] = "\0.percpu";
> +	__u32 types[] = {
> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
> +	};
> +	int btf_fd, map;
> +
> +	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
> +				      strs, sizeof(strs), opts->token_fd);
> +	if (btf_fd < 0)
> +		return 0;
> +
> +	opts->btf_fd = btf_fd;
> +	opts->btf_value_type_id = 1;
> +	map = bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", sizeof(int), 8, 1, opts);
> +	close(btf_fd);
> +	return probe_fd(map);
> +}
> +
>  static int probe_kern_percpu_data(int token_fd)
>  {
>  	struct bpf_insn insns[] = {
> @@ -725,6 +749,8 @@ static int probe_kern_percpu_data(int token_fd)
>  
>  	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
>  	close(map);
> +	if (token_fd && ret == -EPERM)
> +		return probe_percpu_datasec(&map_opts);
>  	return probe_fd(ret);
>  }
>  
> 
> pw-bot: cr

Thanks, I'll send v3 with this approach.

