Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157371;
	b=0jN8u55Y4l92SJacykg+5Ejc3w9JPxRv9dowhqsKGhNOi/nA0Kufq/IfNCV4jbxInriO
	 4H/MkTjqYxAlRexxBIFOb+JnSNmYSCkowtnXP//+Kiqau2tg2v+zNf44fd9VpyMjF8nA+
	 5pxoXhgtn/YynkwnSaOPYiaofLFZLVRXrzbkjJa26shUAnRmBOvKQbZQdE+yVATYiLR6w
	 IfP4dDCbp52u9tDAHu56MHmzxq5CdVUKfx1wwS24SZTav+t8xpnDtyqvfjQzw4Gwfkc56
	 2amYTWr+iN+phuWLMO1N0Demj9Fg79KlQhNPg2D6EjcA9l315JrdSViarhN9H+EqUhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Xpo2Xzco6cTDv/UslrekA8aLAFWkIo/0RM/iM/Agl1Y=;
	b=NdjUxUhyln+/+wpNLg4/LNlG9UPTkGwhx64PAV21YSmCXG5sYRqS/WS+T98xkK3NjI+4
	 6Bqbx1QimwjWxTCl+FaIBxiJSrf1mNx+eP8eTJFheEdmP3Z9L9C3A0fEbzcOAUQi7e3bW
	 tsXODBKq74HbrHs8BwLUogVlmaioHs2ROLhsM3g0tQPC4/u9dOFzdgD5uh6j+dAi8Ww7f
	 3U4cjwfJLvVP7OVxvuh4SIn0UF6ThEP3f6rrdUXZTiPTXLMjGldzHITOURMX4jIEDFUZ8
	 lk8SfuIGFGjUuLty34rA6iPmTpvLOvTWw/PFg4dHM9x/oi2JHIwhluMX9tqdkWYpYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbvnIUP3;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C295606A322
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 20:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C295606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbvnIUP3
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc751eddf25so7498239a12.3
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 12:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157371; x=1796762171; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xpo2Xzco6cTDv/UslrekA8aLAFWkIo/0RM/iM/Agl1Y=;
        b=cbvnIUP3VgCwt/CyoaCeKL+jg5SSSi/dsI+6hReNFEN3oyZvakXtXQbhzk3tgS+8WP
         LrXlDWBsG9EA+YTMphAKlBylW7ggk/lU8ECv7+ToeU1fY2CS2Ldv4BESJ19AWJRGuVzL
         tvGVC/BuWvqKP12Hv+HSukgAcQHBtBk5s0p7l/8kcbKoLd1imd6hEYiBww7k3fMB86ow
         NzR24UVA04lRBCkpgAi02rMRWoaeW+otRrFN3rOOO2Jvj0YY7s+zOWfWQv4ZDhKF1fg1
         uf2Ss4mz7ina81TRR2SdgsKMNOpbP3fFJ4PFqaUY4qbPzQXH3i45SV9E45ewkF2S6vb+
         4rsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157371; x=1796762171;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xpo2Xzco6cTDv/UslrekA8aLAFWkIo/0RM/iM/Agl1Y=;
        b=NHpQZsqDY0PiSR0OFsf8sdP6SErlXlLOGr6lQ5wFnk3jyoh76Co35ZYYzn/iJ2QvvT
         xYHRbk2NbKxTExz6yZ3HnRojA4rcarXTt8f/RK7d4S1Dbzjb861zUgFOfhlCyKShBjht
         jwICIjc/Wj+4M6tJBHkKWWGxqCl7BN8yr4NZLPTD5inV1YtKaqtGm0VhKYXy64HN4OC7
         TJuNvi1d48hkExZhOJxKceQpx2XcpSnva+jfNPHrUXHO5ieoY2qnIh4HIGAsSewTfGvQ
         44a3ejh9Hp9MV9uxY5f+BsVVwCzjZIrwjS/z/37tTNbItE5/Chgn9N4SQcRQCLyNyJbY
         UBnQ==
X-Forwarded-Encrypted: i=1; AL+hErHpSlIiK6z3GR8rvs5X+H0lx4Iy9ezK7+TO3l2AmHsrqSMHcnCKXDZsBdb7PIW7qozNvIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/z05Qa5y7cntjz55bvmgLHNd6jQ/NjdMEaZm/e9+EqNWgPotHC
	PVgj2gn1TYMrpUCrRNB/6ebAdu/NDw9zaNXIitFbVNgq734BsvLfwYV7
X-Gm-Gg: AZFdTZfBvCBMvHRQSJlRdP9kq+SOPOMv9IH4h9ej1iyO6ddLkN76HhIqVYAkDg6jZkO
	HsjD/o/ciQjj+U+ZIsgX3TfiUHXqLg7C2PN3T7xmRhhmVwewzQl3EQEmiga4HEaYbQyA9ElNmt4
	JXVHZrsPqHXQkTLoTu+xQAHuGkF0UCvYf2ZIuK16bEzwnOWCm8cNjdjVfAN0fBl+irsoQdoIzwK
	3bt2wXlXuGPaRHXCwWs47YP5wK4dFL2rwHi3lywzP500F9L/k0Im58AFsnR+rKFsQw8hUvuFXQZ
	IORPIQH3Fb4WQ3aQpQ390Hn9k9XRX0HHo/ilHeZ0bpTcgvg3hkL68fcNtP5ktwmFe4NyiGQGYd9
	rXpE+T3xdHRl9JAwS2cH8HF40YD48PzqdPnjKZM42+6gtlvMre/nBWYWiYPi7RtAr8f17Xinhit
	9VV504wuvi945jmTIT++eYTudUmf6Jk77vVGPjjYcJgYPYKuIaV80qnLCZxtPzhpiP+sE127fth
	cW6aV0BsG3Pjh9/b7EWZwDPZQQXp7DQNvOWE+fukBfYOrTy81+awSMt6MZK2JCcNN03rho9avMX
	hSfwZ7uLaru0lRhmhv9zr6sSeWPFqUuOwAk9kJNov9o+uWeAmfiomZJPdry7IfL1/X6YI6+sbHl
	YqCIHCaK6zXl3nGVgG1aGpPbFKuqO+dFUrEiB
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr39646498a91.32.1796157370495;
        Tue, 01 Dec 2026 12:36:10 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b457a58d04sm26229713a91.0.2026.12.01.12.36.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:36:10 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 20:36:09 +0000
Message-Id: <DN9ONCBOWCV1.2QQP3D7Y2S8FS@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "John Fastabend"
 <john.fastabend@gmail.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "KP Singh" <kpsingh@kernel.org>, "Stanislav Fomichev" <sdf@fomichev.me>,
 "Hao Luo" <haoluo@google.com>, "Jiri Olsa" <jolsa@kernel.org>
Subject: Re: out of bounds context access with syscall programs + tail calls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "ZNV" <mejedi@gmail.com>, "bpf" <bpf@vger.kernel.org>
In-Reply-To: <CAAYXoE8mwGVM5k-qGjBFVym=xcid0Z-dJwQd1rcwSxidMTHB5Q@mail.gmail.com>
References: <CAAYXoE8ORWnqLVofqZf2AxUvnV_Bd1Gsqb3qdJv+dCM2bVkvAg@mail.gmail.com> <CAAYXoE8mwGVM5k-qGjBFVym=xcid0Z-dJwQd1rcwSxidMTHB5Q@mail.gmail.com>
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

On Tue, Dec 01, 2026 at 04:49 AM ZNV <mejedi@gmail.com> wrote:
> On Fri, 27 Nov 2026 at 12:03, ZNV <mejedi@gmail.com> wrote:
>>
>> As far as I can tell, tail call map only enforces that the caller/callee
>> program types are compatible, ignoring max_ctx_access. It is possible to
>> chain 2 syscall programs via tail calls; the second one having a larger
>> max_ctx_access (reproducer follows).

it's already fixed in bpf-next.
Pls check both trees before spamming people.
