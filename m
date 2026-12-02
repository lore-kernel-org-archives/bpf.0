Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241856;
	b=BrZlSlCVARjdKaExPq4AtD72ntJKONYm4QZdo8bOCjdj1l9fYW0DP8NIag2vZhIfUJrc
	 ituVRT/Rh5n22PcTIWTVSWhWeftZdAG7FB9tzmB9cBque1h3ohlfWe+45+50Yl4OypWQZ
	 mqQECYxm+j2i06TCshGbt1BWTtNTMX+7V/R+f6oN2zkjZNuC64QJypiVSsIhW1Oeakyz7
	 dLpionMTqKPf6zuCPWjJFXjS3Gwl+OWyWxVbnIFzKw9L2r+s1Ry6Olbxquzs8clpxLpE0
	 a+Qtd3AGCYuxuBxk+Sy4Wf9qXeBY63uooBA2V230MS01rhB4bbhl+tgwdjiuHPlR/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241856;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x4dQZv4LjkDY43v0bHF7iZT7xdf+UeF9gQyp4hk2zH4=;
	b=ULRe4mTY774eFdesfmxUx5qUcb2e0q0VYakFQqLGhmw6rgRDT3Kvzx9fHdDALIqSB7BE
	 +nY06pnoA1kzwaoR9N75+e4QpZB5sDwCP98TcHJNIP9pXSnwILURG4uELWB7mNMzY5wr1
	 fZ0gcjqr+grsUy2k+1NbLVqmTfTOPpelqiVEP9H8jzx1bX8FCrxk1RLfRPfidCT4OdxC7
	 AqyLX9OKW5azV+BOPPctFALtePtI+1KCNWM2Qx0SrDfzkAWrcA00ioG2aoqQ43yDIecMB
	 cLvp6DM3SDgtK7tHz1+4rzYisV4Bix1RVWeiN+bP4yg0xaCjQf4/xO8T65Rgk2DDoNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AREfQEVW;
	arc=none smtp.remote-ip=95.215.58.6
Received: from mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549BA606A32C
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 20:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549BA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AREfQEVW
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nM5+A1nXjSLbz5ntLmIzkTF8X+TAQ4v+s33UcKxNLbg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796241853; v=1; x=1796846653;
 b=AREfQEVWJN0fzrEDOrFAXyOFZyv9+Git1Cx2T7ojjkDYcWk97uGG9l3Neyb+uGtLnSYBCtcx
 wSyxidP8YHKgWgncOULd9vMgzOfqq4KK7Rk9cXeNqYgrwBTdIBfLqLrHbXfdZWJE2sWOeSqKqsl
 cNjplMZzcqZ51U5uN0Sb6jsc=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e23c070cac7c424;
	Wed, 02 Dec 2026 20:04:13 +0000
X-Mizu-Trace-ID: 4e23c070cac7c424
X-Migadu-Flow: FLOW_OUT
Message-ID: <71419c88-4411-4962-946e-d01968e44cfe@linux.dev>
Date: Wed, 2 Dec 2026 13:04:04 -0700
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
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
 declarations
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, chris@chrisdown.name,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, acme@kernel.org,
 yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev,
 nathan@kernel.org, ndesaulniers@google.com, morbo@google.com,
 justinstitt@google.com, llvm@lists.linux.dev
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
 <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
 <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
Content-Language: en-US
From: Vineet Gupta <vineet.gupta@linux.dev>
In-Reply-To: <DNAI9O880A4Z.3AT1X3EJ6KHCM@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Some comments below, mostly for Alexei; Andrew you can ignore ;-)

On 12/2/26 11:48 AM, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 11:03 AM Andrew Morton <akpm@linux-foundation.org> wrote:
>> On Tue, 17 Nov 2026 14:08:24 -0800 Vineet Gupta <vineet.gupta@linux.dev> wrote:
>>
>>> and GCC warns:
>>>
>>> 	processor.h:232:36: warning: ignoring attributes applied to
>>> 	'struct cpuinfo_x86' after definition [-Wattributes]
>>>
>>> which -Werror turns into a build failure.
> It's a prep for GCC support.
>
>> Sorry, I've been hiding from this patch because I don't understand the
>> BTF stuff at all :( Would it be more appropriate for a BPF person to
>> handle this?
> The BPF side is fine.
> It's really GCC behavior. clang does fine as-is.

Because clang ignores the construct GCC warns about.

> It's arguable whether it's a gcc bug or correct behavior.
> I feel the latter.

A GCC bug was opened PR/128480 [1] to silent the warning but was 
rejected won't fix, for the right reasons.

The issue is btf_type_tag being applied to a variant of an aggregate.

     struct mce { int status; };
     extern __attribute__((btf_type_tag("percpu")))
            __typeof__(struct mce) injectm;

     $ gcc -c t.c
     t.c:3:15: warning: ignoring attributes applied to 'struct mce' 
after definition [-Wattributes]

That warning is legit: In dwarf, every variant of an aggregate shares 
one DIE, so a btf_type_tag on such a variant has nowhere to live and is 
dropped. clang just does it silently, gcc complains.

Thx,
-Vineet

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=128480

>> otoh, Chris had a good look at the previous version so that and a few
>> weeks of -next exposure is enough.
> I think it better fits in Nick's build tree, since it's about GCC
> and less about bpf/btf.
> But if folks are fine I can take it into bpf-next.
