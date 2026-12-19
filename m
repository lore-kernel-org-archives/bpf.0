Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658070;
	b=NHHR/mB0Z1lByqXnBc6YOvHEHx6BAjwV/ZRMauSNl0ova8zTGPFeda0TTLMEbsOn4FF0
	 eCxai60ZUrgYNncfxeyz63hCFO3FBZFbB0mwwtuKY9hjKeugnVZ6fojtbMh18Olk2Kd1H
	 48xOJI5AAVa1yNKu75/2yKzNzsuMjeWlt0Sj84s+ETUwC89I6UwnM0a/odUxjQd6WDzLh
	 6oTZsDqkEiV1LQHSuR6+nlIjJOoBqFZtcX0cV6qYYKWIsjEg/jM5MWQ76PSRoE8l6UtLp
	 RQlXlm1HVty0/tV5hBg5mpvutvuyuJJIItJ8nm14jddPqtOxjPIWtUNX8TZ//7MGwxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=X2YQeYDA6mf7OwxG/HxbmzcVP5nHnIuHjJIhCBYrbSI=;
	b=OeHJzhh/O90VcHAMra1zAZEpgUnt1vV6fZguaTK74sD+q9hX6v+VeZnQCWIQJcEKERa9
	 MkoNZAvLQiiPU4dILRSRyvlsJbHHm8+UwYpXQbVLiPNRgn4EglDGZ8ErZNrPG/8/F3K/I
	 1yCawl1iV6yqtPEOfmBr/P9G5+7gueLplOykHlMOJAat2unFW8FlZa49Kl2EEsArQDeQW
	 HAWlt4YrUhaIPadyS8iUZ7R6XjD9Md7FJnJH0JqKZd4MC1ALdfIjiCVHleOzDwGYPfcl9
	 FZQYhsYQQI6KZ9lYcoCFXjVp/FY8rHAThi8MIlb0wfPxYFht9RXBz7IA6oRsh2w2KNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6disIvy;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DB1606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 05:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6disIvy
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so130061a91.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658070; x=1798262870; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=X2YQeYDA6mf7OwxG/HxbmzcVP5nHnIuHjJIhCBYrbSI=;
        b=I6disIvyxWyhu4VdMQC/vENZeU2vx6WtDAOETfg8T+q9N/pcq4xQAgFHDjJKYig7V2
         l74bwsogxuTlIM5skmw2EnrFnTyOVi6cRD8XUr/wING0h4KqGj2turvruWWzyTXglNR8
         LnzmYEdo9Js/8I/sCCiLT0OIh05M0wZo6kSkdgSlw+p3Z9MajshN5XI8EwvT7vWe3vpR
         h8vX+luEkGxbBzzrHeHwjxD8q/7SEHWZBPszliLje/SvnFp3HhdwuQKXRHw74Uarjj9q
         DaOhHkTT/h5t0ltyTI7MriI69ohkPNe3jaP7/dJY8gki2ePxky69eZzNc6IKLt0m3vQi
         z4gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658070; x=1798262870;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X2YQeYDA6mf7OwxG/HxbmzcVP5nHnIuHjJIhCBYrbSI=;
        b=LfWlhQ6hjV8dvwQByz37639Ueov1utkjTm2YtcRJ0E+ksx44JTE07WDyvlSQiHmZ4O
         hOfhIRv4GXyOmubX9ybL+bjb10JhHVtJoq4c9sqZdtXo6kUJHjgSNKhaFbxh4EHSwCA0
         9EUDD5SMvH0l/NQjmo3YifFPWU5ZQa/GjERXjHeKDJ4orpP0HW9U4XH7thj6dd41UdB2
         sN+57+poZEOMh/6nQf3mJNdhvT2+63RAJ8AiTkbxE1w2zKG9GMdIwUq8jBO8U/vBgE9d
         i9R/Louj/PP6DyW8+ajitkdoaKPEzqbshhhqezKtf9aLBNHctwfUQZ3sXkRwTIoEzGtA
         0MYQ==
X-Forwarded-Encrypted: i=1; AL+hErG2pZ5268XJs8L8BUrJC0KKrl9wmPoOxtspa6x5jF8R2ccL3gEHnE/K9nPNyctQyeJC954=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5ZCbN8Ljj164NyO2dYOmPf3HTR6iDV5oad+XGU36OrMTGbiQ7
	CkkCWXxeE7UPhvFFhSN1ClC75DqwuTCjZk+imr5K1/8pVOcQyOXeYq5A
X-Gm-Gg: AZFdTZd1Y1f8Bh6e676ZG+DdGe6M1+dS3GfZCIVqHzc9ZweWtyv6tVbJnN7pTCdlIEo
	OBhtVn4I2lFrIDSueXomXCCdlxEvGnuFYfW07uXtOxVhQy0feVCafMIr5mzk/6BtlPgcc7E+jEo
	ecijmCnEbIwDQvCBHL5KrLIQ7U+V/NtcxBWOo51WIBuF1LEYQq4ovXHteyShOie1NNKuu/5prAD
	ZKojAka1nge8kh8et5WclckzMCZAZSn9w8GtBCowDoQ2jgPuYBCV+53RDfl+xfyU/15Zh9ltkIj
	XrpWVA6iHOEyPEzMhFMXfQnrQuRg2Z0Om90SaqnWz00C3l3PAFyoL9gviJFx4LUNBvIBpbCoMqw
	PP/kPoMEhPG2kvGr01Q6H5+ux9vknaSWshKhwwQArBJEGqzfDuHSq3FO1xdEGgtNHIztxIP0qZS
	ZTrA3ONJBS4wWMDO0HITkfwtuSeNe4nubNd9uooGKW2T6cRI2X30O/M/aoyOVwkVvFPMvGrG3Iu
	qq1mD/r895DOFq1hqmKKPZ8Ww7lgg7C3TGB1PbRH034J/PRtAeWfpqa7Cm1fL9PBUSJyu7WfTqY
	Jz3c0dVbKiQkLII2TPdJpe8cmNhKznxmH3IaroaMX4sv6zNJP+qYWnmB1XyLtmih7Fzb1uztCCz
	TICxE5E4J0L8E5M7tzZAEcBBp
X-Received: by 2002:a17:90b:28cb:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3b9b3483d87mr637204a91.6.1797658069476;
        Fri, 18 Dec 2026 21:27:49 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4e290bsm3934337a91.2.2026.12.18.21.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:27:49 -0800 (PST)
Message-ID: <db75f00c8e2643040c76af8ff62c2117a721955b.camel@gmail.com>
Subject: Re: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU
 data with a narrow BPF token
From: Eduard Zingerman <eddyz87@gmail.com>
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>, bpf@vger.kernel.org, 
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
Date: Fri, 18 Dec 2026 22:27:47 -0700
In-Reply-To: <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
	 <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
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

On Thu, 2026-12-17 at 02:54 -0800, Mykyta Yatsenko wrote:
> From: Mykyta Yatsenko <yatsenko@meta.com>
>=20
> The fd_array_cnt and per-CPU data probes load a SOCKET_FILTER program.
> If the token does not allow this program type, the load fails with
> -EPERM, and libbpf marks the features as missing.
>=20
> The kernel checks the attributes of BPF_PROG_LOAD before the token, and
> a kernel without fd_array_cnt returns -EINVAL. Thus -EPERM with a token
> means that the kernel knows fd_array_cnt.
>=20
> Only a kernel with per-CPU data accepts a DATASEC value type for a
> PERCPU_ARRAY map. Thus after -EPERM, create such a map with the token.
>=20
> With a token, libbpf now binds the arena of an object to each program,
> as it does without a token, so each program needs CAP_PERFMON and the
> JIT.
>=20
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
> ---

Tbh, both checks seem to be fragile.

>  tools/lib/bpf/features.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
>=20
> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
> index 0367fe520a74a..f94a493c01c76 100644
> --- a/tools/lib/bpf/features.c
> +++ b/tools/lib/bpf/features.c
> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>  	prog_opts.fd_array =3D &map;
>  	ret =3D bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, =
insn_cnt, &prog_opts);
>  	close(map);
> +	/* the kernel rejects an unknown attribute before it checks the token *=
/
> +	if (token_fd && ret =3D=3D -EPERM)
> +		return 1;

Dependence on the order of the checks is not really future proof,
e.g. commit [1] changed the order in which checks are applied and
error codes are returned already.

Additionally security_bpf() can return -EPERM early in __sys_bpf() and
it can filter by program type too.

[1] 1d28635abcf1 ("Move unprivileged checks into map_create() and bpf_prog_=
load()")

>  	return probe_fd(ret);
>  }
> =20
> @@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_=
fd)
>  	return probe_sys_bpf_ext();
>  }
> =20
> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU=
 data */
> +static int probe_percpu_datasec(int token_fd)
> +{
> +	static const char strs[] =3D "\0.percpu";
> +	__u32 types[] =3D {
> +		/* .percpu DATASEC with no variables */
> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
> +	};
> +	LIBBPF_OPTS(bpf_map_create_opts, opts,
> +		.token_fd =3D token_fd,
> +		.map_flags =3D token_fd ? BPF_F_TOKEN_FD : 0,
> +		.btf_value_type_id =3D 1,
> +	);
> +	int btf_fd, map;
> +
> +	btf_fd =3D libbpf__load_raw_btf((char *)types, sizeof(types),
> +				      strs, sizeof(strs), token_fd);

Note that this probe loads BTF and this command can be rejected by
token configured e.g. as follows:

  .allowed_cmds    =3D bit(BPF_MAP_CREATE) | bit(BPF_PROG_LOAD),
  .allowed_maps    =3D bit(BPF_MAP_TYPE_PERCPU_ARRAY),
  .allowed_progs   =3D bit(BPF_PROG_TYPE_CGROUP_SKB),
  .allowed_attachs =3D bit(BPF_CGROUP_INET_EGRESS),

BTF is not a requirement for creating BPF_MAP_TYPE_PERCPU_ARRAY maps
or using such maps from BOF programs.

> +	if (btf_fd < 0)
> +		return 0;
> +
> +	opts.btf_fd =3D btf_fd;
> +	map =3D bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", size=
of(int), 8, 1, &opts);
> +	close(btf_fd);
> +	return probe_fd(map);
> +}
> +
>  static int probe_kern_percpu_data(int token_fd)
>  {
>  	struct bpf_insn insns[] =3D {

Mykyta, previously you suggested iterating through all the program
types present in the object, did you decide not to pursue this
approach?
