Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701283;
	b=HC2ftnUShhht9SjH7dZHiYzySb5wcqB1mc5EExO/8VKgo8q7vR/5XOnkZeitCeZS2vbW
	 C4R0B/EoiHe3nqnTVAif7F41IQkdbs3Oealc/UmY/V5p1sc3F1gkzAv6i5ZaGxCyTE9zH
	 NAtQjQAC8T/7XclEA3uRTBsjzDgwd0RmNNEopTN7hiLd68sbSMFMNokQ0T9QWthxd6A3p
	 wB/m09cTO332/tiO1OymnPI+OaBTP3LSSGS7VH+U0e1G7vbXXte5AKVDsdH/m6XgqqgLh
	 ZhhAWZgZyoAfDzH0tmvel7GUl3H7wcvvjQz9js2rDljze3WWVw7iSCz0K3uyE5LX3CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
	b=UesHKeH/1tNjlw2Oh2DKjpirxGvh1VppijdPu8BTv/REzdigKDewrRGeBWoYRO53UAWi
	 9/b84vkDJgr/a6pNSp2RBgl+RdsAilIsGJOZD1Cy8RnBT8R8J03f9csCMReuMqfSAS3R3
	 1avXqksl0CAMV2u8ar80jnlp8GLFXIVvIeBGtajXW5OF281zcKleaDxrcJKuwlK0ORknw
	 vIgVMjDFMaAw1L/YRoP9U4OsQ10v6WbN28dHvU8E0C91wqV63edzWmTMYTsvwBgfztCwg
	 7QCQexdcQ1NuazRj+TznDN9oOwXWR03Lm4YBl5h984IF7aGfHYNVXFaavyUjcazjsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VTcicjr1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC0B606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC0B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=VTcicjr1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1721909f8f.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 09:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797701281; x=1798306081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
        b=VTcicjr1Rv3w+QcC5D0a4OB1aY+0x3/nPGXqcg/bcqyJXUcaMewj0VJSPMgqsljqVV
         lftzDjcL29NIHxcosI8v+3WMrkgqoDf1AstzGt7rIS+XBJYMCxwVaL1CBsge7fJnl4/i
         L7n7qx5vlPCnbBvcZCQpxl5F2Sx8w0fotQ+qqvpmDgQJQENjGkQ03P8qk6B0+4Vvbob+
         FBZfOTct+f45V3WbVURnp1ipLoZHNbB3tckfKiLklvuqk25qLdZDgMNa+yAKYy/pH782
         a6LebU553pKW7TnnA+e87kF1JMtUjhvKImbwU+/UENNpS1W33Enc3jj1yO9kh36WJdfx
         aKjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701281; x=1798306081;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUqEQ4XZ79F5cYMnveq//1f5tu+yEOcvdaOvnAII4fI=;
        b=xN3S6DK/pe+SdO2/KE8k4b0yyeW2O1D8j6y4Q0VXUg5WDPL/WnlLxbeedj0mn55Cpj
         ZFQpE+/3lxralC3NwQA5Em17bmHofO9LDC3uJnHRw6jKQIZU2QdgL3Ckm2KJtDQkxsMj
         7RYH4bhUXAF2flNG68vys/s8vmV+uPKYCG/V6PwmrZvoQ+zDCKFk5ocZESkm2xi2Urql
         TL4dMQb3Ut4Oij0KW6mt8mGkIbMqsJax7hBcMEfLDpCzVWRjwAFfbf3kW5wzWn5Hw7Fh
         z2tcdH9GNFfi+1nk7qNINrc0wEPi4PmAfiii7HrFEWYXg8gTVS3boUDu1BbNPZGZxiyE
         KI2g==
X-Forwarded-Encrypted: i=1; AL+hErGb218gAQJVwh8r60rSYwuIgkPOVmt5WndjZ6anaq1HZ6f/ek8K7Thk7A5zpiDJFbJn7sI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/plHYR0YfRkXhNOf4Mfdf7aF4Mw0exiD8uLHbenp77Lc+10YG
	FR3tugHaq+hbVmyLqISv/kbV4+r+L77gXIjTMRWtvAtQ+N/JrjPju+9sRPsXX0lRntI=
X-Gm-Gg: AZFdTZft4b0AP7B6b/aNfLASV3H9R7J1sGRdpTV2/fg+tOq69dSvIU1zX3JfVEMoQ1h
	qUUIiRxBcDOCtbp64ywWmjnPMygpq1rIHBlEIa9fpprMO4xWhXciyU8UXE0ZcB0Em9OPvc8PGkg
	koJzd9IBd2ozEewFVGj7hDXcnIp4aw+G5ptxw5+KCfPRrMFVUOr9IwKwWxIP6aKB4SmZ8dFE+Vx
	hvKgXFDsO/+9Z9QJUoHEot0UQJNdw5mTqZ1Bt9ss/vEzCVVGkVAuXWUbV7aP+HkvBUBHaZRdV+/
	UMVXH2k5UxAeMifkanN/A6DjOzk1ZmVvyte4j23DbWJKmLaO3th8uOEOtWW6TvEEtoGer5tT6PN
	USvJXjapnuRhLlvWXIhBMc6wA5RgckKauPBzVp/vglI2xwp7msXLeIttQzpw+6VXXNF36KgSdKX
	QICfAJJO2HHVc/7qYVjbUR5u7YcEJ+jO8nmjj1v56KHDpHNIkRUtbSnwBXVMFxeYqeDREjxDf9T
	+L2/AVoGk/uoqlOJBzeAg1HX9aczmr1F86+/bjWu5Yyv0CVNjE+GsoOWVTEO5qA96II4h2eBGSX
	Yd3BymVL3gHu0S4RQLlVGGsg74774MEXWMuDUW6d11FvTyOKVSs/wHQ7wnVX+kCGCja6iCr3g55
	VinscG0opanYkwTHHR0cXRBTBrg==
X-Received: by 2002:a05:6000:40da:b0:4e4:bdca:65a9 with SMTP id ffacd0b85a97d-4eef7b50baemr3425879f8f.54.1797701281092;
        Sat, 19 Dec 2026 09:28:01 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm1080533f8f.38.2026.12.19.09.27.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 09:28:00 -0800 (PST)
Message-ID: <a09300f5-3249-4abb-9467-546e44356c9c@blackwall.org>
Date: Sat, 19 Dec 2026 19:27:59 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com> <877bh5ckiu.fsf@toke.dk>
 <DNOVMBKY3OGU.3G5FE7701Y9L0@gmail.com>
 <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
In-Reply-To: <da074b84-c70d-4552-a716-a296746ef172@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 19:17, Nikolay Aleksandrov wrote:
> On 19/12/2026 19:13, Alexei Starovoitov wrote:
>> On Sat, Dec 19, 2026 at 08:17 AM Toke Høiland-Jørgensen <toke@kernel.org> wrote:
>>> Since both modes clearly have value in different deployments, how about
>>> we just support both? An attach mode flag (BPF_F_CHAIN_ON_PASS?) can
>>> select between them, and dispatcher code can chain or abort based on the
>>> return code and the flag;
>>
>> I like it. You meant something like:
>>
>>    if (act == XDP_NEXT || (act == XDP_PASS && chain_on_pass))
>>            continue;
>>    return act;
>>
>>> We can introduce the same flag for TCX attachments[0] to
>>> make the API consistent and be able to reuse the same multiprog
>>> dispatcher later on.
>>
>> Let's not. tc progs had TC_ACT_UNSPEC long before tcx.
>> No need to add uapi just for symmetry.
>>
>>> This also has the added benefit that XDP programs attached via the
>>> existing APIs (whether netlink or bpf_link) become just another program
>>> in the chain, attached as if it set BPF_F_AFTER|BPF_F_CHAIN_ON_PASS, and
>>> mprog-aware applications can attach before or after them however they
>>> like.
>>
>> I'd rather keep the legacy prog last and its verdict final.
>> Those apps didn't opt in and have no way to ask for a position,
>> so the order would depend on who attached first.
>>
>>
>> Nik, Daniel,
>>
>> does that work for you? If so, for v4 pls:
>>
>> - add the flag in this series, so that no kernel has XDP mprog
>>    without it.
>>
>> - keep it in bpf_mprog_entry (u64 bitmap?), so it's swapped together
>>    with the prog array. It cannot be in the prog, since the same prog
>>    can be attached elsewhere with different flags. The fast path cannot
>>    get it from the link either, since cp_items is memmove-d in place.
>>
>> - report it in link_attach_flags and in bpftool. bpf_mprog_query()
>>    always returns 0 there today. Admins need to see whose XDP_PASS
>>    ends the chain.
>>
>> Does it make sense?
>> Also how would it fit future xdp_dispatcher-like optimization?
>>
> 
> Agreed and it does. I asked if I could do it in a follow-up, but I'll re-spin a v4
> with the flag in that case, so Toke please don't mind my question in my previous
> reply to you mail.
> 
> Thanks,
>   Nik

Missed your xdp dispatcher question the first timer around, sorry about that.
It actually fits well. The image is regenerated whenever the entry is swapped and since the bitmap
is swapped together with the prog array, the generator reads a consistent snapshot of both
and emits the check per slot - XDP_NEXT continues everywhere, XDP_PASS continues only in slots
with the flag. The bitmap is then never read at run time and slots without the flag pay nothing.
Until then the C loop only tests the bit when a program returns XDP_PASS.

Cheers,
  Nik


