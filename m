Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797298317;
	b=gdmJUNXj1rIiIYRYQPv7EJ3ORM+OeB6hC0TC5NeLpjGrYBO+bUUC461vJvBvXaTv2Mk0
	 d//KsyVLDQRC1lLPVZH6yJoXrYC+bG5vP668xuSwJwweZsSovQ0nhmo+4qOY0dQSPRjjo
	 i7Tv6B+yFQN0OzKRpj8snHkWoayObL+d1BRw+hEn0TSnmmZPvy11aYSkeJgDQI1SX8KmR
	 NDdG6bhgCJoPpwdAfNPyVU2oEuj61hFRbv5uZVGb0ygiJayBlz1ae6cwW8m/9L53FyeHS
	 kIEqCfyxi9lWF0yHk0aB2aBf2khfAtUQSrXX8RJk2hZb+o8l8g/dBX+oigP3uN7/JHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
	b=hTY3yEYTuufq6+QDCreIu8T5zBF4kTVOrb1k3Lw4M2e5Pc07uasHxvQdR2XJsYp3Nh4w
	 SSktHemx7CNF4F3VlvDsW+fvpehLErijL71GhgqpyJ72e0ZdoBZ6sQzT3XtUgThJqAfuC
	 h23zhpeW5FNieRu3paRMJLO8abNaUCm2lM/Ui+HJL8fZPyOWepHEkBP8g8YkGwlACiCLv
	 yDT/1XnEgLmgUqD8zKMFsl2tXjLMVqXkxCvZMeUWQDrFTDkXBv5wOv3HB5phHv1ptfIr4
	 C4t7j5f1gtZufGUNFMqynUZN8zp+gl8Q0mkzvWkSmuNKrtaybG62uoI9PEu4OOgCMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio;
	arc=fail smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E72606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 01:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aVOmYdio
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b89ba69c7dso218371fa.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 17:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298315; cv=none;
        d=google.com; s=arc-20260327;
        b=BM07VW4GFQQhMWZ6ALOwQDOc1QSuL6/rWutkqNoL0dlcxybnbf/uuGOkq0mUvuOAhM
         a8dVfDct4xeuYQMh+c9YI7LWruVASqDfaxN5znUZTwnHY23DWiFQRxn0BLpHYIocQJR7
         hmwYQDvlbu8Gg61vnq4z56w8rQjUp+5Yt/ATyJj5F+Pth+Zfad9uuWrV2MwvUwDARlet
         wMXOJhy9tDUozU4gMdA9QF7fVflHALWUPeXXwnj+sH09CMye+kNqrVqJgi6TKzSjFXL9
         sYB/WByZ5vGnocTT/xgbNr0xQ8gicK83ghBtEbqAlxlS1YbewxdX7bIwUgMlLKxhTK3O
         KkoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        fh=l34uTZAdVeRX4nwJtxBP/1jXFxNDnVczp9CXrZGS5oY=;
        b=WKYaY6qlbRvGa9iGsNg7AIP9VVXLkISJjGMHXmfaZMxJ3CYquL0NWVsgiiZUVHNOax
         mT7qVwfWZWxVb01bLcblJdrGWuE/KjfNaFxB/Z0FFxvx89FU4z238+y/Udg/MDgnTk5A
         klnnbNKDvN1/CHqIFmIjA5+A3v5EqQz4eE9E790iOhfomuNVx5lnDJE+1KrpOic0dHVA
         PN4s5k00aiWHWU9IJAaqzC8dp21+VZ89gzZVrEyj0Z4reBLjHjBKSyE5MP8keYbaycsa
         0JV/aKuFoQcBeyL867FwmA0JgbNfGem47FxF9Bi8S7oxX0y+Ok4hBkkh6TVhKRrbD4QJ
         q/xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298315; x=1797903115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=aVOmYdiod3huai39SFex09NrnKVN9nuveO7fyxE1guTPl796x6AJZUzrtvrOHZpA28
         vX6Qc1P/n/1cyLFzbjwg+0eOR6kZbzTHmuWtd8L6+MaoS2sJXJQPKZMcw2uAr5vbC5xu
         lp0LgzYJ9ArVHNeauJPCk+vTyHu9k58L+eh3lphNupQ62rqx5opAGwqQ+qROQKPwyZgE
         phzdGMlmDlpnxo4vv9SgEOBAf2O/j2/KUIs/9XWjYpbZ2wYWDDsFPKRKDl4PP7r3bHye
         q8U51IErjXBOO7slXYhwAO5o6JUx7G3PiX7t8bfsJTc0+PVdq9XTuf9BYA+v0d8DNIgQ
         EDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298315; x=1797903115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=vJUSKgiEZeCO1M1SkfxYywI7F0mFBWrIwLAKE/nnw6a0aIKQ+gfZx8TpL2ZB4Bt8Kp
         zvzJd9OWbbhvKnbib1BsQPRf1W3esxuMB6V/oSpmI1R7VGgaUIKgpvoQW+0lPgRrL0D6
         1wQ1FvbieOi85mfvwcB455I6GVtgW3AsIDyapb22iXh4yBy25/uDh5xFluhHpMDjFMAB
         oUgwfM4Z+81edoyx0sH9LmNkYcknMMSkZcvT3V8Fpg2mqLuGHd2TDaDIJSrPCIJEOIaP
         NVO5t3N+uhnc9v1xWbJlOUMAf7S04v+q47WR4by8Pgjw+Si6bUNcCp6Zd0cYRDcEJ+hf
         5G0Q==
X-Forwarded-Encrypted: i=1; AL+hErFR6J6a+yEq1auCRa+zEGrrv/z1e5vV2RNqKrTviwGwgYCyPVsSixIDIJiDRRhcWkJXwv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFStwq5g9duRRMp6oY7mrxH5WRHZKdRlaEFd0RA1k2C0FdW+va8
	ftUQnPzinrc0CD9bMTC03ztJi3P8a52nWnPk0buSQI7M4N8LnxYkDr9slg/3BQBqMZO+/vyebqu
	UYu48JgF3B9uwMGQdPT6FRKuUNzcU2N8=
X-Gm-Gg: AZFdTZeraGn7fvBAfJv8nfB6ulhKkMfdj34eJ+fYszfqS6CRi7DiBa3q30HWRpf7LFD
	almGjpAAMQ8s9dJbQ6OnX78x8EGsRe/0GhiR0qdXdFMmvKVc6/3hFoOIC/4CYMwn1CyFuTSwTXl
	4sYxAURWnXGd/6ZWhKWh2kw+4q7YJ+b+KnPCVWmFVhvVa+5587Babdv6CFUZXux8yFvVtxkiLTy
	PtnksfcGBod3XmGEUD9paVIz3bhRQGm3zTDb7Y28fHx2Um5yV+RKk+MhLntAyRVYOXWerpkKvSB
	pTF/oRKfaBj7WVVN2wunPoSsO+D+UPY9C8EOIK0f0vCdh690F63Bdw7vBP5KhSB4H3Q/EEsoXf5
	hPfdUMvMG3BL6GVzOdgKgAwuiGwBZpJmSb8YfGw==
X-Received: by 2002:a05:6512:3095:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c53f0574f8mr238454e87.1.1797298315346; Mon, 14 Dec 2026
 17:31:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-2-surenb@google.com>
 <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
In-Reply-To: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:31:43 +0800
X-Gm-Features: Aa3M54plAiferpeTGJtkio0UpF_LWJOZEWFjh-E--CHrI3KB3yRCWEg1JnHKtx4
Message-ID: <CAD0eUrYGm9KGx5j6wa2-phnp9TBNwrebnM7dVp8GD_i2Am-cSg@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:37=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/14/26 03:21, Suren Baghdasaryan wrote:
> > vma_start_read() must be called with the RCU read lock held, but it
> > releases that lock if it fails to lock the VMA. Callers therefore
> > have to track whether they are still inside an RCU read-side critical
> > section depending on the return value, and the two callers compensate
> > in different ways: lock_vma_under_rcu() drops the RCU lock only on
> > success, while lock_next_vma() has to re-acquire it before retrying a
> > detached VMA.
> >
> > The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> > vma_start_read() to drop RCU lock on failure") because mmdrop() had to =
be
> > called outside of the RCU read-side critical section. In the current
> > code, the mm is dropped via mmdrop_async(), so this is no longer needed=
.
> >
> > Make vma_start_read() always keep the RCU read lock locked. This makes
> > the locking simpler. Simplify its users.
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
>
> --
> Cheers,
>
> David

LGTM.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>


--
Thanks,
Chuanhua
