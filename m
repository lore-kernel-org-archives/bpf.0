Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787598;
	b=z3XqdRml4rk2SjsDkq26RNghMDIPG64cJk3WLACmaJkibFXrWHPY8RGx0XdsXgyWm8jS
	 k5UnkZblHPHwGwClfXXFT01cKv8sA63n4xq6GN39Hr66F2y32fbJ9Z2IT0R9vUt/Zpmrw
	 6CqkhtauPFoUS6OiK+egBCkCe3xI2ckk7gIPG2GSscXH4xxpzVhUbzKJnl9KlxopGFGf1
	 KcQX5kXhKBXaDwSeLg4wJrggjfgInjQftYtNt6Dm5fHIk9YC8iSDVXIfBHMuQSwe1tHLt
	 2m1BRnnoeWo3Vl8hCoCTg1b1QoUJ3Vv2tR5kp57831EV9Dxy7M0ATSHtuTfc+Ssk0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Vo2YlbY2D6/NXotVfbopJb1CoC22xTCISvuTrQYRM+c=;
	b=Urr5Ft3vO6s1RwfoGJA69/OtTh8QVtAnzg4VrTrh8Rk/vWCNcn8gB2vO3NfLCJoXHvjU
	 vLbZ8O5kzEtPCRjnuYu2tsKqe5AiCPfMo2mp+mjG4j9WUxcLankd7HeHOdRc2p0ms+NAS
	 B3QoqnJvCtYsbyhKvWQ5TujEUCTq6nc1CXm1dXLLrEsfgX838UmvwQRo6BAlifpcrbK0+
	 7bAQZyBPWRvf2FuclF+jF8pJRV5OoxLceMpsd7ASiMGhRWCkBPakVrbibhx7mytLoIOBr
	 5lCPmwmHah7WIgQHzJmyjhVTTOiZd18+uyZ7N9M7Z3qwKbM4DGCDi4XvDPNyI5U9Z9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHCI7UkF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D809606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 17:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D809606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHCI7UkF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so15956025e9.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787597; x=1798392397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vo2YlbY2D6/NXotVfbopJb1CoC22xTCISvuTrQYRM+c=;
        b=BHCI7UkFPxNi8gR+HVYHsbmwOutlrGAe/Yce/kmIXaNDgidgG8I5sj4sntb2zr7x/Q
         gswpc6DC9QKBFJNS7NIArD9yvNYeu1omndM6bU6vfuacki47KfOw3EsXTzkC0/7owXEf
         b1K1XHqJ1vmsnfydhoR8/e2wqJTNRCgY0d3TxxIDrxHFVYbnAiOwixeFjgB+n4zyNxVF
         3qWEWkdf8YsEk0v1tv4cqCGCm0UbXgP2G76rSr7o1q9UUayH9TX+uZHEoIAciKcexVq8
         mwI0o9oVg+8k5MlVU8bnUdAT3niWTba5zsRplloizNX/3upH1rSvptbqBdVA16KkM5Tf
         U9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787597; x=1798392397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo2YlbY2D6/NXotVfbopJb1CoC22xTCISvuTrQYRM+c=;
        b=SeNXHOLaf6pwmDK7s7Yavk4jG7rPlx7bA8bIfTnm7PkeXoMpcQS/fswqMQZQwOrLkm
         yH6W74voA7Xp0JV4NSESYivRtqrc1ljhGBRtwFXkmBGIkmzPdm0F7k+opJPsfdSRukxQ
         n8DbPWdjsg0h2nj1juqyBtoFMkRwTibRhE4UaHWe8sVbeLGK4QLBvQMjYAqCOFOC43q1
         01HSPuhYD+oWBNGx+uo7PuK4KLziaP6ZyXg5ZKh/OfCnlGja7TtqKpdhYpMHQeCWnBF9
         1v+RGY3B0Ztxx+FPCdEYymjV13spB/P0mjz9mhyUTjbkyW8dVwaBnij3YxCAM6Lf6U3B
         M/Mg==
X-Forwarded-Encrypted: i=1; AL+hErFJGmhj3ZrqBQwxDcF58ZyO4DMG61hdx8mICVPWtvNNj29E9fU98FLEXDdxqzztnidkFuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3nxOs6qVcETKD7uUwX8y5OEMJnk07nWnJ/7/QO5+WcbjOpAX3
	DB78xI3+GVaGmVezC0orK5c2j+WlTPRR8VA+pA5FjdmhsLSsk0xH5iPx
X-Gm-Gg: AZFdTZcEBNxVfePbYaa5KjE/OQKcKg8oHyUirjZ7v2Wsfn73w2S6W0+eDj8tCKsnC0Y
	4eClCl48yTIAZp0DFdhgwiiqs3A5BXMd4RKAxEVS7T9PXp/HFLcGa5Xt4CsCi/eB81LsY7Fnm/y
	taZm0u9/FxSyA0+I4EzHpy8rWlln6eOzhGzByO0cD9bVGS87GKOuhs9Slq+4Y4Tu6J5hIlIncJP
	BVU8UxwWKPZKUcazWtKAOnUBRzabUSvCib+98jA12VMR+6s9PZaqUbf15PvUpEkCxR6HR+xC6JJ
	BeifY/YivnpJhZEbQsCxxzYBfQ4ASEjKEgl1B4Ik6UEJZ38M3pTDGXrH1Y1bXk4OSY2dyq3Shqr
	ZZ3vswBLfnbrwOPHt2jTuOVbdfrpRP9RHRTJICw6fxN3zAaoh6pwRz09uAYChLIIEI7ZEY6wvef
	KyyMEQsLyiaXwee7us8dRqkzuMyQn/mQZsKjYN9A7YjxU9qC/rYkMUCUBLHK6blTwrWtMI4+Ens
	vUly7//LJZYnjUTvswqfdMt9igwsn0BNMRskrN5wRArm/+eI33+EWuqId0WL0/k4fqScdIStBJF
	unYsxbiZQ+sanu4iLDPMOGb1XA83+V3OwIVu/FaUC9x7IGPUCeCLDyX9aivF2pzIoNxKOvMEBPW
	qzrvWtSDxUllDU03JooTn55f4fRD3BLr3Ng==
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdb2575f87mr90385965e9.8.1797787596600;
        Sun, 20 Dec 2026 09:26:36 -0800 (PST)
Received: from ?IPV6:2a02:8109:a307:d900:43b0:a42f:f5c2:e298? ([2a02:8109:a307:d900:43b0:a42f:f5c2:e298])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm155657295e9.12.2026.12.20.09.26.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 09:26:36 -0800 (PST)
Message-ID: <fd7c5e7d-8188-4590-b559-f0651bb467bc@gmail.com>
Date: Sun, 20 Dec 2026 17:26:35 +0000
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
Subject: Re: [PATCH bpf-next v3 2/3] libbpf: Find fd_array_cnt and per-CPU
 data with a narrow BPF token
To: Eduard Zingerman <eddyz87@gmail.com>, bpf@vger.kernel.org,
 ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net, kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
References: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
 <20261217-token_narrow-v3-2-1a0032f1df47@meta.com>
 <db75f00c8e2643040c76af8ff62c2117a721955b.camel@gmail.com>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <db75f00c8e2643040c76af8ff62c2117a721955b.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/19/26 5:27 AM, Eduard Zingerman wrote:
> On Thu, 2026-12-17 at 02:54 -0800, Mykyta Yatsenko wrote:
>> From: Mykyta Yatsenko <yatsenko@meta.com>
>>
>> The fd_array_cnt and per-CPU data probes load a SOCKET_FILTER program.
>> If the token does not allow this program type, the load fails with
>> -EPERM, and libbpf marks the features as missing.
>>
>> The kernel checks the attributes of BPF_PROG_LOAD before the token, and
>> a kernel without fd_array_cnt returns -EINVAL. Thus -EPERM with a token
>> means that the kernel knows fd_array_cnt.
>>
>> Only a kernel with per-CPU data accepts a DATASEC value type for a
>> PERCPU_ARRAY map. Thus after -EPERM, create such a map with the token.
>>
>> With a token, libbpf now binds the arena of an object to each program,
>> as it does without a token, so each program needs CAP_PERFMON and the
>> JIT.
>>
>> Suggested-by: Alexei Starovoitov <ast@kernel.org>
>> Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
>> ---
> 
> Tbh, both checks seem to be fragile.
> 
>>  tools/lib/bpf/features.c | 31 +++++++++++++++++++++++++++++++
>>  1 file changed, 31 insertions(+)
>>
>> diff --git a/tools/lib/bpf/features.c b/tools/lib/bpf/features.c
>> index 0367fe520a74a..f94a493c01c76 100644
>> --- a/tools/lib/bpf/features.c
>> +++ b/tools/lib/bpf/features.c
>> @@ -111,6 +111,9 @@ static int probe_kern_fd_array_cnt(int token_fd)
>>  	prog_opts.fd_array = &map;
>>  	ret = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns, insn_cnt, &prog_opts);
>>  	close(map);
>> +	/* the kernel rejects an unknown attribute before it checks the token */
>> +	if (token_fd && ret == -EPERM)
>> +		return 1;
> 
> Dependence on the order of the checks is not really future proof,
> e.g. commit [1] changed the order in which checks are applied and
> error codes are returned already.
> 
> Additionally security_bpf() can return -EPERM early in __sys_bpf() and
> it can filter by program type too.
> 
> [1] 1d28635abcf1 ("Move unprivileged checks into map_create() and bpf_prog_load()")
> 
>>  	return probe_fd(ret);
>>  }
>>  
>> @@ -696,6 +699,32 @@ static int probe_bpf_syscall_common_attrs(int token_fd)
>>  	return probe_sys_bpf_ext();
>>  }
>>  
>> +/* PERCPU_ARRAY takes DATASEC as the value only in a kernel with per-CPU data */
>> +static int probe_percpu_datasec(int token_fd)
>> +{
>> +	static const char strs[] = "\0.percpu";
>> +	__u32 types[] = {
>> +		/* .percpu DATASEC with no variables */
>> +		BTF_TYPE_ENC(1, BTF_INFO_ENC(BTF_KIND_DATASEC, 0, 0), 8),
>> +	};
>> +	LIBBPF_OPTS(bpf_map_create_opts, opts,
>> +		.token_fd = token_fd,
>> +		.map_flags = token_fd ? BPF_F_TOKEN_FD : 0,
>> +		.btf_value_type_id = 1,
>> +	);
>> +	int btf_fd, map;
>> +
>> +	btf_fd = libbpf__load_raw_btf((char *)types, sizeof(types),
>> +				      strs, sizeof(strs), token_fd);
> 
> Note that this probe loads BTF and this command can be rejected by
> token configured e.g. as follows:
> 
>   .allowed_cmds    = bit(BPF_MAP_CREATE) | bit(BPF_PROG_LOAD),
>   .allowed_maps    = bit(BPF_MAP_TYPE_PERCPU_ARRAY),
>   .allowed_progs   = bit(BPF_PROG_TYPE_CGROUP_SKB),
>   .allowed_attachs = bit(BPF_CGROUP_INET_EGRESS),
> 
> BTF is not a requirement for creating BPF_MAP_TYPE_PERCPU_ARRAY maps
> or using such maps from BOF programs.
> 
>> +	if (btf_fd < 0)
>> +		return 0;
>> +
>> +	opts.btf_fd = btf_fd;
>> +	map = bpf_map_create(BPF_MAP_TYPE_PERCPU_ARRAY, "libbpf_percpu", sizeof(int), 8, 1, &opts);
>> +	close(btf_fd);
>> +	return probe_fd(map);
>> +}
>> +
>>  static int probe_kern_percpu_data(int token_fd)
>>  {
>>  	struct bpf_insn insns[] = {
> 
> Mykyta, previously you suggested iterating through all the program
> types present in the object, did you decide not to pursue this
> approach?

It's too complex in general case: you need attach type, sometimes
attach target, sometimes you need to return value different from 0
from the probe. An object may not have programs or just struct_ops 
programs.


