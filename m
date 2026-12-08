Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688585;
	b=ZnVmTSDf4dNqOJpieWhjGKR57l8y0JAQ681A7D+nTlQqHx5N6qqhyM8OEzR4yZ1Cnu8W
	 /qBKmoIlmTzTFbwaQ5k6sZeWsClWgeaeTEFIe4Of/OqyGWxvjiV+TqyWY6X80dF/BQddU
	 c1FfC7doa1INWWz4df9OPjMANXBxsj/FKTvJvkrnxS57PuKOsVjJsWzoce6XHmAFzeQnV
	 5xqa1bGiw0pJAnezZi1fLRILULPUd0AYL3+XuzmR1XtklXvF5aDtJ7+D/UcHxUASaCjMX
	 Qs7VIp1nqr7A5B70n2QkgvC2B97+BlF+lJlw9xlauDufbFuVoZI8rUDQTSUTFEz4P/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0cOT0Om1x3L+uN4OYpyaF1fPG6Qa5i+usXXs9CYu0g8=;
	b=H41l4XJKPwhVQyNX03MR/P0JfGzkMTnSOyblUimQdqG4foiISoB00PcGCRz3isKMmAip
	 KHDngpnxa1hC60y6GWRp1liXF99z7SeiTMLkXTVkksIANa8+yhqg4zR9ug0GoreGsX/9c
	 8cRah53W6ALF06M4s0is0cKPq6ilqbmgfOlqySqWa9W4ojqhfwa4N1obkY4pO96aJWDy7
	 E2GlCniWmMEbvR5uCvFeZZlsPHcxapsuD8Ae12FExsQ+pBgJBXqppVBTDgzXjsZaUbh7B
	 XXlZjnxzUItMYn64cf2atk7w6ZSXffyFwIQ8ggzbVSurPIY/CekqgdAJaWckKjkHRvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uG3acFTF;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A1B606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uG3acFTF
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e2e3488d2cso504527b3a.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688584; x=1797293384; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0cOT0Om1x3L+uN4OYpyaF1fPG6Qa5i+usXXs9CYu0g8=;
        b=uG3acFTFmDT+Chwc9p0Y0avRRBducTukpkl6Wb4RD7vh8h9wLMcVVVIr8+D0Fy9F4V
         TGaDAAwGegBfmoDaBckEkknvriQ58+OMZqArF90F8HnxgOBtROEDIkzYIVr7lhlY3MQ8
         866+0M5eLrpj1cCKulhJxYguPohhQ7urjwkmnlQlEkjbUOepMlU76cbbax2MwG7nw2uV
         qy5d1HjSUcxVjLdIJA2S2fny+DzfZrxpd+NRTuYsV/A9UB0gui2eMf9kakJVT6tKHWgO
         URbBd0ARB7QWLnGSjiyULQ73wJzchgm/f97Dw35jyI7D5eAHAHJBsLkUIXaprh9RUxaD
         ffiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688584; x=1797293384;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0cOT0Om1x3L+uN4OYpyaF1fPG6Qa5i+usXXs9CYu0g8=;
        b=qgQLU9N6B4M7j0g9jaGYB6SG9/AuB2PGCOR3CG9NSMUVdaot39TfobvSpJBYJxfXUZ
         xtnEiWj5Gm95lUQTYzR9q97Z9GiBxRpw3ZmogwnsY/hy013ItbRV1dHVh2PhxB1Egxr7
         tbE39BKxMYussO/pOvCqtQyZ2QK7BppFtwQ/JW/H0J/e4x1IzlHzhJHCn9ubRSV0TAh5
         Yat8RE6H0SI3DsVCLQFj2Y6gimAYg4nt58Rmxge+9Q6VQeeJDrpYlHl44UbH3C3QvLUt
         OF6nkwUiedRNHDHslYQl5vO65YLbmSv8dOTmTwGEsIEuV8rnk2Qyt1yFkd/7+hDa8l/z
         Zvhw==
X-Forwarded-Encrypted: i=1; AL+hErHoPfWE7xA+tRZKguDaoFabeXL4ToYPfG08kUyIDJjaXQRSskmd33d4wrqg+9SyOfqRj5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/odZIFpc8rr2mQUvQIYoPwl5Tp7omJLZ6eBj8vOC+9JqxZwzge
	bESO64ihF64VPvK2X5LDayTjnYZ5jQIg8g5HHK1EE6UEs7/cGF+d0amY
X-Gm-Gg: AZFdTZfHGheAQg5WLaTbFqZ7yRZhFfZ7Ea1OqWH/hpuOvNVZxzJxKPh2shagbCQ2RmM
	H/uo4HF0uz+cN5UCl8LGdxZTX3gotYg9LAa6z9cUEFVarSNPFs+E0H6Ladogma/3yBsFHdqocRK
	uUokxXeI59qsqxIFD4VTnuCrumNu6+IJ8CndGtLLY6CoDeEFd7Seb0kd59AX65xhgP3j4sUSNll
	OFdStvZpiWc1KpEmi7kpGneVQ66kiruL1tMb/QpAmndvSsUR0FGuQYaryv79LDjOUpLjHGjvTWo
	hXxuMkja3pegb8iUe3yrDnKg4LVuwSRsrHzbSsptWw96I4d1/1UlrSHBl2mBPBuxSqV/5NqKGyU
	Ws7m7FmLOLhFhDLH99TZifeo1LCv77XuGuwsIKM7VTSa4ho5nn3BonAtR3k+LfgLvuejSc/7A9N
	hazXw7KX/81G7JN8NF68irV/zf6pkAhDdmiFIQ394Zwi8Rl5rQj8V+QIAB7kGWW/eRConW/OBpO
	95783uOP3YYJxR4luQQpC8i9xHDHWEVyl/D9qHaZBTjh62rHFfB+iGrzOQlSz8W0rTCLe/32rpE
	10O1jNcWljNMuCHfJRQyUsjgW5EBOoX7kFRa9XxL1BmiIZ0SSR+DCgdwCA==
X-Received: by 2002:a05:6a00:908e:b0:8e1:8f12:314f with SMTP id d2e1a72fcca58-8e18f123270mr5165490b3a.19.1796688584415;
        Mon, 07 Dec 2026 16:09:44 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm6826435b3a.19.2026.12.07.16.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:09:44 -0800 (PST)
Message-ID: <6c0c25059c67332a1ec89f6423ef76b1bb31c5ee.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
From: Eduard Zingerman <eddyz87@gmail.com>
To: Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko
 <andrii@kernel.org>,  Daniel Borkmann <daniel@iogearbox.net>,
 kernel-team@fb.com, Alexei Starovoitov <alexei.starovoitov@gmail.com>
Date: Mon, 07 Dec 2026 17:09:42 -0700
In-Reply-To: <20261207185929.26595-1-yonghong.song@linux.dev>
References: <20261207185912.26513-1-yonghong.song@linux.dev>
	 <20261207185929.26595-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 10:59 -0800, Yonghong Song wrote:

Hi Yonghong,

...

> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf670..b2c863294d56 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c
> @@ -1031,6 +1031,20 @@ static int insn_bytes_to_bpf_size(__u32 sz)
>  	}
>  }
> =20
> +/*
> + * ALU zero-extends imm, ALU64 sign-extends it. BTF before v6.0 has no s=
ign of

I don't think we care about the kernels older than v6.0.
Especially given that this is a safety net feature.

> + * an enum, so accept both forms when bit 31 of the local value is set.
> + */
> +static bool insn_imm_fits(const struct bpf_insn *insn, __u64 val)
> +{
> +	bool zext =3D val =3D=3D (__u32)val;
> +	bool sext =3D (__s64)val =3D=3D (__s32)val;
> +
> +	if (insn->imm < 0)
> +		return zext || sext;

Could you please elaborate a bit on why exact `insn->imm` value
matters at all?

> +	return BPF_CLASS(insn->code) =3D=3D BPF_ALU ? zext : sext;
> +}
> +
>  /*
>   * Patch relocatable BPF instruction.
>   *

...
