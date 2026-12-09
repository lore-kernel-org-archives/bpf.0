Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858081;
	b=JiRzSml48oDFU8APEbETRUqQorXdsQ+6895k+AFLh2S+kSodEuFvhTjcY4tnvObsOOJm
	 PihHNGAQuY/18sHIud9hnj+coIxkAStehmO9eZg6pk/BJqQgf9UOEL4fi3L9FRL7XyixX
	 mVKkzRNldMDeCeFPGOJJONhXcHC5OoDa2W3CdwfwvwPmvV1MaHMTJ/61pX2WdF61mh7qY
	 wXFEud748QcwEexqdpY8Cn5n8S/AEuBkcSFJSXhMiii321L4kGrAcI/5afrZMhwAfOyzS
	 o+LbMo8CDhR4Qk0N1FRncMOdmp3XqaAlORuVZsqxWJ1GmjbzI8P171qtXTfWmw/TDvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
	b=vxWEH8oO1T8FgP9xCmhzM8KzRjcge67zAF86/VHGUCsRO5dzVL1P1zuyb6OJZszayAT/
	 Uu+T7BfXcH8pSuNnC6vZZBeP7wCLD882WTG0pwhLX7IKMW0aG4X/7bolFNMXqjdk5hxa7
	 PXG0EpDd8nHyCGzzvAWWd+I/14yHcTaWiC3g6EWSnXeXIi7jP9TYLHx4XmSa80fCoy5QT
	 q5XLWzpg5heiG0wL3+GzQVUxMMpaIeSQ9TU89FhVijONOcpYf+VhhRnp1XpmpiJjwTddf
	 MGCavgz33R+O1Te1X5xFHDY1OcBwcQg6PFwvxPMYlIr6OGRq5Sm+yUq3NH4kOoyTE3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36EC606A32E
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IsQnFh4f
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so27280f8f.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 15:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858079; cv=none;
        d=google.com; s=arc-20260327;
        b=GjchrQAqlvAIDwRlpWhR0317sp5OkWih7YKfMVOvnBoe7CpWM/XztZfj9yyNBNHMJW
         4FYkqUacHu+ttm99o0BDGAlZ1nBLkarmfKLWwi0WjzyeQ2so0MIFKGD8vi3HRqleNVk7
         lrLcQ4dx7E2Q8KO308FPLLdwOLVFjxAEZq9mqaHt4e5JTH40/K6WT+SI5cI+gLtLPzO+
         k1K/f1nViWsLoRu1crtcYmVhmPhJIP6VV2J1VAphzlKYLe93dWi2AWcHuBNBaCBkRZWb
         gjeAA4cxy6J5BMZGyekLI56wooOVzN8cOUfu+nLt3twuR+sr8DYqaDLY6r5uvIFFBSgu
         rQEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        fh=vzVmOm1VLTZJdHJCVaPtQs55nFxl8VpgdNR6oNOF0Dk=;
        b=SJM9/4/EDVOx9zHKgycWvEbPHyNR8R0yREbp8epFZGYgA/TnABCOWpZI2mOmcvs7O+
         EyvNTY0z8YhBBYJG6RAj/1Q6YvvAVTp6PV1gYr8bhbAzc4Ffy9rjLyDfc/QDO8HxphFY
         7rmFfmm75dlGwG7PDmmT+TxziuMkRj7OwhJCXttpSsCUJvY9LAeNbh1FsgQyFFQV8pZ7
         3ipDjSYz0BOOhWWr2V97GVBr/ExW1kV/jEwebGHZNgs0TXxu+3s4xs1QCbsEV3X9a6yI
         4QAc42vRToUevzLW6IlTwsdPR1FDLHBlK3vHdSQTGkKtbo59eqOAVa5Vb4CaZbkjnZRb
         7Law==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858079; x=1797462879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=IsQnFh4fgYmw4GEqzbBlDtgPuDQnP4gSCh/7PUYeLapjTX1XSESN/dBXBD3cqe7KK3
         EHjCw0B94IDr0aOCPc2aesNGouoeTgdt9WIs1e2JeS+BHOqpnWnmoogG6EcW3pr3gDxw
         AO01I2HJ10o2oBTHgbaQNADRUZBehFNuADLYLX8tEkjlPDE2UBx00l65pX4HzWYkIVj+
         49rPmHHWnC+Jg4ookbu4selYOjzgUMcMPuirUaKHLJ/RRaXyyyEIM/303u7rNh8Q9Czz
         jS2NQKkUHobY1kvPe+HF9O4ldRxKkyhJzbfoIiTNfXCpNOwlrJJF9IgsyV+C2CPQiL/l
         tGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858079; x=1797462879;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+tGoWt2y00c9BQYB0ig+YFN0vngqpYvv5yyJxr1tvs=;
        b=WnVvUXB/x2jHiYLtnmZ9ULVHwARk1KytD7abOACzSHZMhx17KWs7SZPkun4CymZIYV
         SIvziLnLg5Lx4XMpksyLOB7T935irmnxDDddBKaYwmUOsrgB4mNty+tU95xZ27y3q7Ti
         +3BHigVXX8Geez3n28C55S9auDHWV7oZ0r1LMP2IDntTBJBRTvNtXWYmTvZhFdQcntfh
         koS9DHLonOffAork1Tiw/sdH/G9lAeWiDTTJIFVvYTqHjkTzNoCgNSnHX+Cy91S0+lQT
         6gVEin9cs/MhpM+pszNILOAg/H/+SjaYowD9Z5aZ8ly+E2ZJuduQ85nHGHWRJeJWEj+j
         LFZw==
X-Forwarded-Encrypted: i=1; AL+hErHxLTwpYAUhtHLpgNeDYMEbODLvtTj/9rmyfXHdvwI7lm03rU8aOuYZbKqk25SBgfx/6Xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaJ7Ebx2APi7cBdnRUfnIECsoHiruGx5KF8hRE4HVBNbeGAN3P
	SPP+6J7p796IJfkq7J7TBP8FZEfBbemrmQQbTB3D3y7oJ4ibPgldSdNjN1kAUaZWWPW56+AYRwa
	nZr4j5vorW8216UFfX5ow/vm4sqcGhuw=
X-Gm-Gg: AZFdTZcZAgMPph8jMQZb5CrZ3pgbvagNMmKMw2fGCfUI//C1lbu5wpcruoVywIfZCrJ
	mfZjjs0dyxpk5LvxodflXj8qNO69buBaFXbq8qcTiE926SDa2h8D8XRHPuCZQjqD7yiIpZBw/Wb
	No+Q5F6FcQh9S9lXke93BoIWVh0So3KYWpM7eobQiKxk88iOuT9SOPj3MQwP0YgZKXKayExrC4n
	LWdDBt/Ka75AO3zNK7bDvVVdHeiebIT3q4JzVUDInTvKTsKyGnQ37WToVY2RhtYgY+InI31+EOB
	LS6aXTE/oYBKlE5M7mnZpCSRB2TTycHMEcWcwD4Ge9+baVCvuc+a79S29N15t0oJhL/BtKyCmUQ
	6ti2WctS71c/tLWt52t88jtEhkc8qMUj0xx1aRrgQz89f6CknGO9mfWzzy8wG9FrwA9PWzyRmDA
	iNvAGUiCUKWzeBszViN9ZS9/K2YVczqZXBG2l/c3Y=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id
 ffacd0b85a97d-4e04a82cc13mr6640890f8f.54.1796858078930; Wed, 09 Dec 2026
 15:14:38 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
In-Reply-To: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:14:27 -0800
X-Gm-Features: Aa3M54pYp2FMtLyGNC2mWNdFX6kh5z4cPmZmedsrUlsJKQxy6A8NHh7vt2ds3y8
Message-ID: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:17=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracl=
e.com> wrote:
> > Since this extra BTF data is not expected to be frequently used, we nee=
d
> > a way to have it enabled without costing much system memory. We use the
> > same tristate approach as was introduced for BTF inline call site info:
> > a new "vmlinux.global" sysfs file is created. The data itself can be
> > built-in, or built as a module which is loaded on demand.
>
> Let's put the VARs into .BTF.inline instead.

two different data sets for two different use cases, is it really a
good idea to lump them together? I'm trying to understand what's the
really disadvantage to separate vmlinux.global set of BTFs, and I
don't see much. why not?

> vmlinux.inline is loaded on demand already.
> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
> The kernel code doesn't change, and the next kind of debug info can go
> there too.
>
> Also drop DATASECs. kallsyms has the addresses.
> Without the offsets there is nothing to dedup, nothing overlaps, and
> kallsyms can stay where it is.
>

for static globals name is not unique, so having offset/address would
allow to disambiguate them, no?

> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
> The name .inline doesn't fit then. It's new in 7.4, so it can still be
> renamed. The diff doesn't do that.
>
> It replaces the whole series:
>

[...]
