Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=V6uJVVG/OA2kjooyzBvxe/teCYEJxZG8Z1jojcxDMLYUk3tAtDdAy65mHL7/UmYYvLpX
	 TGHy9ywjOIepttrtEKIAI5pJJKvviXICSaAZ5oL8jr584VZxTs0BrM53hVWWCFO5HBsvU
	 wq4OKDnRLxTiRfzJOimQbmL2mVi0ancE2Ygeh1ARiKvwpHT9KtYCFG0hdgkXFBUV+Ax0z
	 3FUiip9wU1YOQz9WDnGPe3Uls5B7EV7e2H5qLdvzWiNC3UmMtmKCRIUGpIFF4eHH6fGd5
	 axabFnCLZIk+z3Ph0zM8r9vyf+3G7v3tvM/NFgOJbJ3CLCwJpKg1mrIyz2BXLNriIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=P0EyJCusQLCxH+tIZETN8U+YTE0GDfyLk0gANHEr/qyn4THp0i6ezDfcLnuXp7QruLeM
	 IlbZXF+iPznuJX0+PXgx33sGZ94I8uUjgVHgy2zG8Pw+zfO5QUVq/GDA2ZuefMKDdiyvX
	 0BZTIotCop6SDXRbg64xjJHynRyJdZlxkqzEOk2eaiZaoHt820djlf75s+ACSp95wxdgo
	 govgKvao/xxT0FCnAHzrYmJerH8Pd43IKKlIgQhTzj3Jszxrw+fHXRcodVSdoF/314ep2
	 u8MsW1pPIyh75IEEoJC4OFm65Hj8DG3O7wJh0YgqwfhykzuGpyeYTzgkwFfWGvw87mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D964606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D964606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f05b465cd1so11512805ad.3
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=G2+pAtYRAXwnS6+eZKkdK031NBP9gU9fK+6/mjl4JhZc23PrfiXdG/bN08H3cVGWAh
         TSyQhlrINsskFYJNG17OK9+L+rQ8LH3KGdfCNO7UAiAHQ1TGCw6oQemUjZxvEHS1UUO2
         nHAXpC3naQ0g3NM38pjASTtLEznxprjmbyHQMP1IiG0DlpT7ixhwpNjd0X0/AN+I97MD
         lUzlbSUiLGc3Z16cQ9TuQH9Z31c9tshh2l8VsRk/gE8QgbdO7BVUCT3LoQCm3hRnCGVM
         SNXdS4Nf/+6XxkyPJELpNTkiLTTLrmRVatBEJx0sBSDBn/FVJpm78C24dgxMf9+v6Qqu
         /qXQ==
X-Forwarded-Encrypted: i=1; AL+hErEBpqP0gUuyL3h7G3DBh+jHEpMLtyYhpyh1IMi2kVEWx1jhzrdIEgqanC41bP2BUfUWwGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYFO8/mFJ0E0AKL1n4qHXRRIxTjIr3H3KQBChXt13bFyCPrKH2
	rdrYep0bJFbG2IsFk6pGMYdqsjsoCaDn0yjsv2F677xsmKQoljeuSUh7
X-Gm-Gg: AZFdTZcbxmsmS7RbDzqdMpt3KL5o77Uc0gipSMTCyxG/yD/QzMQkXF3vJRSrVBhv1vU
	VRvq5QSG5MZTUb3a381TFka/VKEIFNHCGyqA6M/lCNmYZS7ZqbVP9eXmV0I0UkvyeQ5PZeTH02k
	GG24rkaXAXUvrlzmgw/rm9MjGT5w5POqjNtHxjpcroh4xFnznsP+O8YeDudVkGsBb7Kz3ttQtlG
	wLFLDkl670/0lad9rby585rgNiAkjl5dBWAAlPj+CDc4fwOTqHxRxOmWNCVX3b8+fhImXACWx5/
	/2xx9ae/DMrbm8N6nxpP/oi1daKx9j10x9+I1dbknMapjj4e2/Mxqh5yHfcTZyedMbFl4TudE6E
	0EcZEbYHgHNDw+PcOG6wkXXwvJi+pfL9LIVNmSptoWVaxPvnAh6uMSKOL6X+g5A8iFmF2x3j+FN
	GN1++2aCQbdv/NVK+CZJ4kqTFRdnMNY+RB1dmZTJjV92RuPS+ABqE9WS1SgkMl4sdwUtGrIv+la
	q8jtJjsueq7Xk9bU8edTbrHVlp31vKhonJwWxX/N0UIKCt7seuF1B48WE7+9yXSrTE3vZHgCjxg
	iodbYCrXovWSPqXqEd7N9LSjOBj/ckuv+QRXdq//V7KHEqJuWqpGS2x74tvSuebs0JRerEJdyx8
	Qke8weh0v2wcJKwHqoEPRbNsYdu6TYzNY8c4=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

