Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413686;
	b=eG2CF9nxQRMFWR8ckC/PIuPOoJ5eo9IqHH0DexRr6Q3WUbpuyK2QqaCKN72/0VP0t0ef
	 1ntfwau7RpwGm8DlY0KGn18FC2JFUnYugc5ACYCKKW/bGSOyM8uteW0cb27RfvwQ/3Gcl
	 +yCqeJiZzhcFZaVvZdraBILsrhFK/UDzxdBBzn81UFxqg1ike4wByEovigasUxmPixo0x
	 MLBmzPUb+77nvPkPbg1UxybFdtpEwbMhC4dVuPl+XJi4uah1ulBUaRPa8fszhw+FVty/l
	 4p1d+ASteCSrBCFIzNENoAmaItq+aB281DG3L3LnK4KqQyNusjy/Gg+MWdu6UTcc86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
	b=XoF3PxK+njBA/0EUjVUR9RICoihoyuaoYXjvMlPV77aYpQy6gd4AwiQSXP0tliEDb0qe
	 8NpceW/Qc+kmCxD5bozM3MCTM0xiJGGFk4PgQFW8I0KV/8vdiSfTuxaWmLsSGdRqD25or
	 tIhDkTLJwpSyVa5gEnnWgW+qOJZKPF2ND0x99AAI58blE54vUjXUVaJFHzVq/Aya6nyFe
	 6ImAWWqAB++BT8L0v3Wn7gT0x07h24vAOmOuzX9rWP95T4+oTuMuCV58mLKGbfn+8sI2d
	 yHN8WOxjubU+my/gjKFBAZypdwdlLKrizEn9BJtOhrAN8SHKkgURI20wo5wwlSzWAgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B30606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0426a65e0so8539225ad.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413686; x=1797018486; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=q5IGlpoc2xFLE5ZHS85k5rmm6Z2OfWKYt7Jj4NCPAaIs37SOM8Q8KpZdorpnBBWta5
         SKXGasEbnh1NAbrKoSdpCxIjY99QZNzz9K/R95fXG5MmXBu3ZVd/1l74HlbV7mxDfKUT
         2SlJRnjRnCJ4zwV1ZMAz8lBKbP3/qmN6jXKM/lqFMyCKtHXIBBe5okfIFXSCWH3pi79s
         2VFAXGQlhLcEUtTfHmT8pf1kKn/6Wv5mnFw4nGQL8Re+3pszK7muSMpn8HRlOoDBXkqV
         eox0PT+KUtdqonEHFy4EgR1cVLJ+ZV5xqBIc0wdDvld4hGJ1b7BVutjSMmZeAcX20LHb
         RWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413686; x=1797018486;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=LPxfzno8iKdpfTuyL7wpNVWGJRH6CBLsZaY58t+JTAIkwxsdf1KlKwmDOO7egslG8h
         9kr78ajmYi/pBekJNQqj5DrdqX68l/SSXHrDvL3B1LUh94uQ7+WTvO07T62XP3SteX93
         J7Bv+7qA6zxvL98Ap/FZbZ6NDCOKtZAm+pEHGWDnpwYAxbxZMDtPhjHIlcjUAA4ZQSLA
         9/vEnXemF0JvnJZDOt37Io/CuhoCtLcEu58ecyS1g/bMT8rIZ13aBMpW/scfJ/0571tW
         9bOjJ/pniehHiHE+qGmEBh8cpAkksXwQjkucl3Z94JN04FxyNClofoVo32mtXBR5vbxD
         I0mg==
X-Forwarded-Encrypted: i=1; AL+hErEwQwK2mFV2o3f/d5QoG2I24D9tD7UPHaF/526vVGLxeF0Ku1McxKgDqQSB7p9JG37dr+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIZA3FgM9Bntv20g5vHln7J1L8a++rWEiYn8gMpCmBsgrZEQow
	TMDkVI2zfKJfGfVkI7WSAAjujEYql09ZjXIPNgwHnnoZ4b79rDr/xMgA
X-Gm-Gg: AZFdTZfuezWrYSLHDcUTKlHXsoPr0H9P6hjeCuc89km1IHbi5alPjaCcyruhtRDzT1/
	pNsHoHFoLUb3dXuxWU9AflYi+hEt8Af+CUmFTtiCU4EYscdnUsHsnaIO7FNDYwht6u9md1my4jG
	fChxkXODGh/qiSi2I9AshWQ83eTLTbKVlhcOQYB58NBpMSwp6W2EqAGBHvf2RznctIrU38lHNLV
	Vds6uKc5PKNy90Lx/N5L4NbqhG1bkSZa5dKsOGbb7XdNKzHhecsycnkLWsiwiilB1o6w6fopF+q
	vlnI8MgHopCW4gAOM5mR2Wqy6+N9ff9wotIXFeAcSPUD6dH0pPNaMXrbN7rE1L6R2B4x4nrUfy2
	FCBu8w9ZvwOJtcZKAd18HT13FGeutc7NftHFYET7pLh/7rrKoy7qq6VQF/L/TCE/9pD6g5FEa2l
	zEdN4znO058c6qONrY1+Hz2Nxj1ljU2qINmXgzk4nEaYShZrNCM7VYE50Xxpn8vBsHG11DAvl6g
	Qq1oSrJos4VXPYmI6j5ZJPpRpHXr4NVYz4MGl9NwxbZdukEIP5I+wC2BTw4Je6ZzOihN/ITtO+s
	IZay1gPGlBHFDBmYSi8CJtfTPztC9VuBsvghkdBxJTENBDLvsccB4zrd8G+ilxQr+akmu53PUII
	1xwaifcJDRVwPvjWIJHSCER/qUkMPVwq7mC3m4C9icb1amOkK5LoTq8Q=
X-Received: by 2002:a17:902:ce08:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f1ba0fe22emr23607945ad.26.1796413685409;
        Fri, 04 Dec 2026 11:48:05 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm17689685ad.9.2026.12.04.11.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:48:04 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:48:04 +0000
Message-Id: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "KP Singh" <kpsingh@kernel.org>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, <bpf@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>

On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
>  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-

Pls do not respin due to bot findings until you get an ok from Christian.

pw-bot: cr
