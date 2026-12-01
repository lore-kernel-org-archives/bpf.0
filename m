Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129374;
	b=E1ifNbI8ZJpSoCzjFTUoFwrhs4kcE8QYE9zIiW51+9EOFG/uMFTbTln5dDwoW0XWtJ23
	 iBKn4XHRB8HU3krwFq9PFkXbZ7LWJKFl0jvd3ET1gOR+SZYrYmEAOEx+MmKzGb5U579fs
	 TrdWcs0yHff5FvRR6zkfCJhZ0OSoGe1a4F8zWtGZZ/H9wjBPEydS8qgK3cELPUGBc1XOa
	 REMdFhCY2Vguc4belQPiAM6vPa9tT1ThKMY44jIes3nQhxR7OgYyhWdowpm9qwy+NR8tn
	 +Ek762aLwN4yB/+Lhz1o0ZTaYCWUN1u060XlwowYrnJ0yIdmQDFUN9SfijwdEARfSig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=D3Amkab2BWD9otrGGOXIRfSAzwRzaISCdxRZyWXAw9Q=;
	b=owZ2WfmIqd0yZW2f6Bqu22W2d4/tEAAb8LonpV1y1krHwoZBI2jwgoMgMFsEXML2pkQp
	 o5/sVOapLUVV9Dw3fk29KvS6tm9t4WPGB3+kC5MdJsMTVA/6b+RYI3nzcAblhp7JaMVuw
	 hsE8NJWXh+X2o3YuEZhJAjXVTgItnNub6ebrlKyM2U6h7EGlwIuOMyKWLqdu5YUkkpCKp
	 U4LhRpWakcFqDpdy5ohC/8OCvbSpWz4vD7bCLgcniT6DfAnkTOj3zteYXkph0lCNDJ2zn
	 ODaICJBJt8OQIPqdN09PF3HwcLdDOK5HoeBUYlKY5Wgr9K/5SQOfZ7Uhn+GZf+sb5aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4o3+CdI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F0B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 12:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4o3+CdI
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so2451888c88.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 04:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129373; cv=none;
        d=google.com; s=arc-20260327;
        b=T0ePxO+RryfLzazvK3AvWbr/R5JLHZgrEVoEKxU4dTNQPVu3+TIi/d1GFXLC0FgWL+
         hzzJIvo5aDj7u+dvXpeWPslK5PjYMRczeIblaB1KDNtZOl9vYlmh0T38nDJi9LhmBe7a
         ay8vC/qamlMxboXZxQOVTcNz9vFtG8I3otftgiN4scM8MNmtC4IecT8RQpt0mj8q80dN
         UJdQR0M9IbSQu5KjxbC3tUZSCqxTFMYlfvJPZfHFvNjA9EyWQycO6vwO+e2nc8J9ArYR
         jV2Utp75qtLthCTN1Mv1I9M3wvVkX5hHaruPquyXsVT1QnH1V1JQuN0euFd50G2j9R3D
         /EPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D3Amkab2BWD9otrGGOXIRfSAzwRzaISCdxRZyWXAw9Q=;
        fh=zNsuZm13sbxK3DVy/xI+XX6vBTH38Bw4csxAQ//B8xQ=;
        b=NUKArl/50Y+JZuH/8NACSJTi+MirPP/D/lBGg+ArIxyPTw4hDIoL+B3oP5qk0HHVIw
         nggSkfrsIBqn0oL3y+Bg1emiqWZ7zlc+O2M2Cg5vTMJASckxhDO9fWB7gkZDy4Sv7sKP
         XmdLmAa/ZLtAO/z/ptS8gEafs1TiiqYp1OzQPn8y/ffR2Q9QPa9wHOB080m+QMP7DNy7
         7Pjvis4BS6q3xBOY+gsr4lbr0sIfeC3mIjEe7A+vqvLY9lEJKpYYBT6iTqtRA8HtSmZV
         s+0tMmoXssj2M3noI6FS0oghq7I2LkFIdo1XbPUYVnLLHd193BjGTfXIJXouU7X8XQIL
         xKHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129373; x=1796734173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3Amkab2BWD9otrGGOXIRfSAzwRzaISCdxRZyWXAw9Q=;
        b=J4o3+CdIg9DMCs5p/E8Zcghl0YSu786ATNFUH1ZD1J/tOzfpnPpN4DCeTn0j+NTkQx
         HylOoMxZRp0GYafXRn+0qcnRxsnpSWa3p3HV3n53Z42AaLCQYrk9Ch2IrQmjYDl14EHu
         t/CWrqTy7Vb3sWq/txZy47QN/lhBZFyDsNHrU2mEhYApVDqoDm2YjLUEHTRaxBJoxLmw
         fZmKlcsZysdRMZrN9X4LzeKo8cR5ciFp+34HpSaTbiphdzgt9jjQgbgQbjig/iAIQLl1
         DqERRDejG29klpFAH9lQZqoMebUjoL9Gnmy7AFeK/iX+ppDeBL7zaTVWGH/vRY1XPBrq
         mmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129373; x=1796734173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D3Amkab2BWD9otrGGOXIRfSAzwRzaISCdxRZyWXAw9Q=;
        b=w1poDCI7tPIYOcNzVbNeFJS896Iiip1CB14vPi60dRuKtMSYzWZsqcNZYomVqYseVX
         nLJluj3EZD5zBMa4F8a0zfZhe6EG5M0IRVUkltn5VeXKKKOa+5+7cg445ALfvbjZ3uIX
         LUm++jFgX2w51dLFJr1na0YNtD1UN6pmS6mrt2yWSfXClzt4+1VPnDo8RKjpuN38k5KR
         2DoviWYFbgWTKF8l3fle5HVETHbvHyoQD5NmRMdTUpj23FdXoRIkGVx1EaKeRWV+fvjt
         o5EtZHFhRPiqdNQ8G8nfvKaDnhzPE6cQnTSXcMA62UlF8IupIcIe9hs3GnsCtqNtntYw
         K11w==
X-Gm-Message-State: APuU4Z8ofdj01ibPqDymeqsx/TU47iLFtpyYhG9gIE98Q/onxBN5YU/6
	jkPykuIGtW4vPQHzHZjAG1hWuN9W+f+swaYHLQZU/Rz2+Zx+0yWyLd7hAePhpOBJfMtWMWws+NX
	K8+MEWc540GwLCE4CqQQF3PjqCs0BfwzDMCBSS1+ezF4n
X-Gm-Gg: AZFdTZdtBc5GHgBnibA9J61SGeg4hGUTW+6BcD2iSpSv/WAEkCI6zNozrVZ0QVHXkgb
	E/voIsmxl9OVSrFyXw5Ku5GSRmO0YXX7QxFmHy+auVO2N2FhCFOLpidgIXhJ5coXbZY5jVxiblj
	l6K2ObE53LzfxpCVA0HEZmfw77PIjKDhNaAqnTc/hapmJPPej8w17CMHz9bOlZqIAiUZSNPLJ2A
	5PQYRcFBFu0eFfV8dkR1+DxtlnlSBoaaDkvRw92UbwFQS2EEQwLxEpDDioz5kgarmqoSDIqgsn3
	FM292gsnkLzKswn/080JVMt8AxzMv5cu3tCmOUbTE0FBSo5VLE8FhciIAoUMx4oNF0t5AuoMRdI
	Mn7sFY2gz52CqIMpOKTaLO5bF65kEfQKds0yV5w==
X-Received: by 2002:a05:7022:b044:10b0:19b:39f4:88c9 with SMTP id
 a92af1059eb24-1b5568a12e7mr39071664c88.10.1796129372925; Tue, 01 Dec 2026
 04:49:32 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAYXoE8ORWnqLVofqZf2AxUvnV_Bd1Gsqb3qdJv+dCM2bVkvAg@mail.gmail.com>
In-Reply-To: <CAAYXoE8ORWnqLVofqZf2AxUvnV_Bd1Gsqb3qdJv+dCM2bVkvAg@mail.gmail.com>
From: ZNV <mejedi@gmail.com>
Date: Tue, 1 Dec 2026 13:49:17 +0100
X-Gm-Features: Aa3M54raMQ1ZS3qZGyeDGY22wQapXCoxTSjxzVOg-WW9159UyZ8qsmYHt2XXyr4
Message-ID: <CAAYXoE8mwGVM5k-qGjBFVym=xcid0Z-dJwQd1rcwSxidMTHB5Q@mail.gmail.com>
Subject: Re: out of bounds context access with syscall programs + tail calls
To: bpf <bpf@vger.kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, KP Singh <kpsingh@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Hao Luo <haoluo@google.com>, Jiri Olsa <jolsa@kernel.org>
Content-Type: text/plain; charset="UTF-8"

CC-ing maintainers.

On Fri, 27 Nov 2026 at 12:03, ZNV <mejedi@gmail.com> wrote:
>
> Hi!
>
> Verifier computes prog->aux->max_ctx_access, a buffer passed to
> sys_bpf(PROG_RUN) must be at least that big (see
> bpf_prog_test_run_syscall).
>
> As far as I can tell, tail call map only enforces that the caller/callee
> program types are compatible, ignoring max_ctx_access. It is possible to
> chain 2 syscall programs via tail calls; the second one having a larger
> max_ctx_access (reproducer follows).
>
> I hope that the fix won't be banning bpf_tail_call in syscall programs.
> It should be possible to augment compatibility check done by
> bpf_prog_map_compatible. Apparently struct bpf_map_owner has an
> alignment gap between .sleepable and .storage_cookie[] that is large
> enough to host the 16 bit max_ctx_access.
>
> Reproducer follows. User space invokes syscall1, which in turn
> tail-calls syscall2. Syscall2 loads and returns an __u32 at ctx+8192.
> Since syscall1 doesn't access ctx at all, sys_bpf(PROG_RUN) permits any
> context size. User space invokes syscall1 with different context sizes
> and prints the returned value. Size varies to make it less likely for
> the context buffer to end up at the same address in subsequent calls,
> making syscall2 sample different locations.
>
> Example output:
>
> 0
> 0
> ff2950a3
> ff2950a3
> 492f3000
> 492f3000
> 7bb8
> 7bb8
> 0
> 0
> 0
> 0
> 0
> 0
> 0
>
> k.c:
> #include <linux/bpf.h>
> #include <bpf/bpf_helpers.h>
>
> SEC("syscall")
> int syscall2(void *ctx)
> {
>     bpf_printk("syscall2");
>     return 2048[(int *)ctx];
> }
>
> struct {
>     __uint(type, BPF_MAP_TYPE_PROG_ARRAY);
>     __uint(max_entries, 1);
>     __uint(key_size, sizeof(__u32));
>     __uint(value_size, sizeof(__u32));
>     __array(values, int (void *));
> } prog_array SEC(".maps") = {
>     .values = {
>         [0] = &syscall2,
>     },
> };
>
> SEC("syscall")
> int syscall1(void *ctx)
> {
>     bpf_printk("syscall1");
>     bpf_tail_call(ctx, &prog_array, 0);
>     return 0;
> }
>
> char LICENSE[] SEC("license") = "GPL";
>
> syscall-oob.c:
> #include <stdio.h>
> #include <unistd.h>
> #include <bpf/bpf.h>
> #include <bpf/libbpf.h>
> #include "k.skel.h"
>
> int main(void)
> {
>     struct k *k = k__open_and_load();
>     if (!k) {
>         perror("k__open_and_load");
>         return 1;
>     }
>
>     int fd = bpf_program__fd(k->progs.syscall1);
>     int buf[256];
>     LIBBPF_OPTS(bpf_test_run_opts, opts, .ctx_in = buf);
>
>     for (int i = 1; i < 16; i++) {
>         // do different size classes to avoid sampling the same location
>         opts.ctx_size_in = i * 16;
>         int rc = bpf_prog_test_run_opts(fd, &opts);
>         if (rc != 0) {
>             perror("bpf_prog_test_run_opts");
>         } else {
>             printf("%x\n", opts.retval);
>         }
>     }
>
>     return 0;
> }
>
> Makefile:
> syscall-oob: syscall-oob.c k.skel.h
>     clang -o syscall-oob syscall-oob.c -lbpf
> k.skel.h: k.o
>     bpftool gen skeleton k.o > k.skel.h
> k.o: k.c
>     clang -g -O2 -c -target bpf k.c -isystem
> /usr/include/aarch64-linux-gnu/ -isystem
> /usr/include/x86_64-linux-gnu/
> .PHONY:clean
> clean:
>     rm -f syscall-oob k.o k.skel.h
