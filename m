Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994403;
	b=I+ppNptdm9fU6jZ+B/7XalrAyJodXDyQPxqgz/wseQm6kK5fOIjheaysnuRMMDBNNf1G
	 gEdxmVk4uRJjzIlGHW/WglZsMz79fIfZynnrxbU5eNt6OhrAZkMBbDwzpGIBozxzfvmr8
	 HU6y/htQ1j3p3NDBeiHU7cRvMnxXwMhxi3k5oWqbQTMyZPurPw+TRAdKm2KxyoMJw0Rwu
	 hrVkx4AO4YwL9JVaSGAD+IrtrrV6UIlUT6x/qjZzQu29zhbLP8PVY4ZxhUfpCFNTom4am
	 1VFYk6mRFnKoG/UaGmJlZ6GVQpVfMWeuDAY+dYXYbkNA4MEVrAanZocA6oVh9GCboOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
	b=FB8kTySa/iyrcmTTWftpnZvCjxIUlzZbej9nbPSM2oQfLGpn8TlqQfnCcSHZREfjBRw3
	 e2pbMJsVKzho369tROggbyJ7kusbvWCAUGzzwkg5Y2/DUTzt6SqwxknhIuA5Vl4d8oDEY
	 YH1fkdnPHxbY2QZKO+XGXkjGNw5hjU+M/tmEr5Om51tkpRP9GOjr9vAU/tAHir91C6k9W
	 MZMWCA8X9vjRa5oblNKVxnXd1U3n/leMvKDJPJ1/ZXKNowYreop+APOHgWzsZpt6lWuoK
	 14pNH/yv0jFHD1okH+3uh5BIvvUQQWgD/2b0AA7l40Mh3UOJ4mLWWO5XcDeC9CFGgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KojJAD3c;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C094606A33F
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C094606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=KojJAD3c
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so562302f8f.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796994401; x=1797599201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
        b=KojJAD3cWidTKv7ZqeZDo2TvuWmzHyOzGr54oIUwUMGLIWh3APavtfouysbWzDVuZU
         s5EuSnc44rIzlOLfHmynygI6VmSETN3YoZlqUrJbAz/mdR1PtUP6irJhpebFLS4tMW8z
         tOllg5yz0lE3MstZMxhkzGNfrqN/E8hJJMDo0DA/sDvpLYyM3d7Rc01B3mhtV8ZfWd35
         GmK48xvarz6vdUDuGfjfwKnNKXuzxCBThKk37W4WnldnR5HBwm8QOnOAvYlu2ujabXyu
         cARj18SbmZpaGVPQVTFC/g9KM0PQiBNz6louT/SGeJKLBKJi72ZVAlTvTgLr8DtJWo+B
         1N4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:content-language:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J+JvA/iWW3INsVKPMKmnnrsmwdtfro1Y/NehQcOsTpc=;
        b=Lyx2eYRyW/O0eYj/zG37Bk/5fBky6gdzQoGneFQUk3LAe9WtoNxLQUSJqM/9jWyi7E
         rhrlN4GJsm4h3vACuFhjN3ZEK0v6OQjqqBlFS4Xl+gCtpUDQWlrsKTsH21LwDcHY682l
         GkifZk9SS1vjQ2wWV+FSQ3QE5K+vxaEJpf08G8ns6Kb3bchS12IaoTMZ5pLpO+3v+zjS
         Rm9SQCy15NhPF1XZNtg6SBBks7pY4lQgK7RkYulWucFazM5wxkavO2x9zVwU1q9QmdSN
         QnqsCQ6k6oN8EVNApVqffFj4G4LTPfCZ8Erfey2BG5OKU7K+5wUn8qbHx2NdlNDm+bvR
         btjw==
X-Forwarded-Encrypted: i=1; AL+hErElWEjtsePgIIBuLV3M7drfwyV99SAsGngU1BGn+55ykvRJRI6j3UHdNax/lMYppIX4iTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfa1hIgFGaxeSEI0l2yLU7wzxnCxQsqa/MnYA+DYKC1kHHaGZk
	L2MGrpXBxnqqeP/meJmJZzbDFTf2V6KcgsBJofTl6diXDjXk2kjv0/Z5hcjDZvulQQqomCoLpKT
	h6DiQoYk=
X-Gm-Gg: AZFdTZdwYkIAYcJwA0Ou9DyOR2xGk0De41gNyBQFaGigbPMf43+xk4PYsnZCP78uxjP
	dV5J5aJBfWDoZqJKgIcJGBK8l9q5IwV0jVseIWvycnrOLocGuSjdRuPAPrqV42Z4BJX7TeTp5j6
	kcYw6K64a5QDoeUQuYHSITK6u7t/vhqdFHk2Vg9HlLDPG8EnH6ABFD+U0SG+ofbW0aTrSw6AL8+
	DIm1+3TWPwGdPBzMLx+hH1w6gLPNQawlLzsccmxJUfSwsDJyQewkNYn3nHI/eB5Shl/G6/lnKNV
	LOvFQjh0TuLIZHt5ecsOdjc9xcRQQMRJbALdqccoTdHkM/0QsPhYFINCc59X56+bfLTRA1S7897
	qgy3/QEyIKlx68ipCoWGkLeQkLWNBkqCKLI5rjHp163o5/I18KUWTRJq5bemJCzgCOAaYvi32gA
	uz8CwhlWXUtmwL2zJ6pPC6D2ZR1zU1QkHPR14bq8mOze+zI2FgCk5OwJiVPElPqv1+GWUww/Tvl
	Pght3Ry0Fx57aRCN6Di8iapG13G4BrroAQPd9t4rtOHnxQHryV5Hl3aWfxUWuMJu4NcSnAjDbna
	7BcdUIXAZsqpzfbj4NpQSoVleDQR7b1uV0DISoularux9PRFEGtX40M7+7Q=
X-Received: by 2002:adf:e199:0:b0:4a6:4687:233e with SMTP id ffacd0b85a97d-4e33a14038amr4267856f8f.7.1796994400814;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3422538c2sm5146318f8f.32.2026.12.11.05.06.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Message-ID: <d111dfe3-6351-4b9f-8608-8ffd8e5fc222@blackwall.org>
Date: Fri, 11 Dec 2026 15:06:39 +0200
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
Subject: Re: [PATCH bpf-next 05/15] bpf: generate direct-call images for mprog
 chains
Content-Language: en-US, bg
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-6-razor@blackwall.org>
 <sashiko-outbox-263453@kernel.org>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <sashiko-outbox-263453@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 15:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] bpf: bpf_mprog_compile() leaves constant blinding enabled on
>    kernel images
> - [Low] bpf: bpf_mprog_image_free() removes ksym before execution RCU
>    grace period
> --
> 
> commit b658bb54302b57d435d0b803392b281cd6268235
> Author: Nikolay Aleksandrov <razor@blackwall.org>
> 
> bpf: generate direct-call images for mprog chains
> 
> This commit adds bpf_mprog_compile() and bpf_mprog_image_free() to build
> and tear down JITed direct-call wrapper images for mprog chains.
> 
>> diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
>> index 1394168062e85..b756931a00c8e 100644
>> --- a/kernel/bpf/mprog.c
>> +++ b/kernel/bpf/mprog.c
> 
> [ ... ]
> 
>> +struct bpf_prog *bpf_mprog_compile(struct bpf_prog *const *progs, u32 count,
>> +				   const struct bpf_mprog_jit_opts *opts)
>> +{
> 
> [ ... ]
> 
>> +	len = count * per_prog + 3;
>> +	image = bpf_prog_alloc_no_stats(bpf_prog_size(len), 0);
>> +	if (!image)
>> +		return NULL;
>> +
>> +	atomic64_set(&image->aux->refcnt, 1);
>> +	image->type = progs[0]->type;
>> +	image->jit_required = true;
>> +	insn = image->insnsi;
>> +	*insn++ = BPF_MOV64_REG(BPF_REG_6, BPF_REG_1);
>> +	for (i = 0; i < count; i++) {
>> +		*insn++ = BPF_MOV64_REG(BPF_REG_1, BPF_REG_6);
>> +		*insn++ = BPF_EMIT_CALL(progs[i]->bpf_func);
>> +		*insn = BPF_JMP32_IMM(BPF_JNE, BPF_REG_0, opts->next,
>> +				      len - 2 - (insn - image->insnsi));
>> +		insn++;
>> +		if (opts->on_next)
>> +			*insn++ = BPF_EMIT_CALL(opts->on_next);
>> +	}
>> +	*insn++ = BPF_MOV32_IMM(BPF_REG_0, opts->end);
>> +	*insn++ = BPF_EXIT_INSN();
>> +	image->len = len;
>> +
>> +	image = bpf_prog_select_runtime(image, &err);
> 
> [Severity: Medium]
> Should image->blinding_requested be cleared before calling
> bpf_prog_select_runtime()?
> 
> bpf_prog_alloc_no_stats() sets blinding_requested via
> bpf_jit_blinding_enabled(), which returns true when
> net.core.bpf_jit_harden is 2 (or 1 without CAP_BPF).
> 
> Although the image has no user-controlled immediates, constant blinding
> expands every BPF_JMP32_IMM verdict check into a 3-instruction AX
> load/XOR/compare sequence on the hot path.  Its extra allocations can
> also fail and silently demote the chain to the indirect-call loop.
> 
> [ ... ]
> 

This is intentional: the image follows bpf_jit_harden like any jited
program. Calls are not blinded so the cost is two ALU instructions
per member and only with hardening on. If blinding fails to allocate,
the wrapper runs the C loop. Since the image has no user controlled
immediates, I can skip blinding for it if preferred.

>> +void bpf_mprog_image_free(struct bpf_prog *image)
>> +{
>> +	bpf_ksym_del(&image->aux->ksym);
>> +	perf_event_ksymbol(PERF_RECORD_KSYMBOL_TYPE_BPF,
>> +			   (unsigned long)image->bpf_func, image->jited_len,
>> +			   true, image->aux->ksym.name);
>> +	call_rcu(&image->aux->rcu, bpf_mprog_image_free_rcu);
>> +}
> 
> [Severity: Low]
> Does bpf_mprog_image_free() remove image->aux->ksym and emit the perf
> unregister event before in-flight RCU readers finish executing the
> image?
> 
> If a caller unpublishes the image and calls bpf_mprog_image_free()
> without an earlier synchronize_rcu() (as expected for future TCX and
> netkit users; XDP currently calls synchronize_net() first), CPUs can
> still execute image->bpf_func after bpf_ksym_del().
> 
> Once aux->ksym is gone from bpf_tree, x86-64 ORC unwinding fails in
> orc_bpf_find() -> bpf_has_frame_pointer(), marking unwinds unreliable
> for livepatch and perf.
> 
> Calling bpf_ksym_del() early also does not skip the grace period in
> bpf_prog_free_deferred(), since list_del_rcu() leaves
> !list_empty(&aux->ksym.lnode) true.
> 
> Deferring the perf_event_ksymbol() unregister into
> bpf_mprog_image_free_rcu() and letting bpf_prog_free_deferred() delete
> aux->ksym keeps the symbol valid until execution ends.
> 

Callers unpublish the image and wait for its readers before calling
bpf_mprog_image_free. XDP does this with synchronize_net in
xdp_mprog_publish and tcx/netkit already do with tcx_entry_sync.
I'll make the requirement explicit in the changelog in the next version.

Cheers,
  Nik


