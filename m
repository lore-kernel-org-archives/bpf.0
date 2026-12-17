Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531436;
	b=Yt8kTtpa1t7P+RKVhbaWijY3g/oEkpjW7Bvi+MTU9WmFsoCIvxwTcGpCe2MzP05nvNzd
	 3uF45BXpvBu8HSu++H4PNmB2CiDJjAmiW7q+K8sulF/xzhk2+h9OfF4pfbb1On0ZNNGG+
	 7bD4dTIERvYRIVc1hmG+y3QPWHNNgw+S1X3mf7HvjqKkyAociDaJhjvC4PYQFLCKMZlv0
	 KucvCuHw0WD58GlVdqbYvMMxgSZ+845Jv+RBpjbphZXnF81zezB65sue536ys7MKYhZZR
	 cRNrmMfAZ4Tjsgxb9Sj4G+zY7LhhIPEn92uISd9lmSkIKefp2OM0dY7oMqiyJU8tlCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
	b=M4IyRVtJN3PqiO8TZ4gEhGThQsW9aTmJIhbeyDZy+BJnHgZBw7+brbJ5IRztFJKXeaCe
	 2hqBJ66mHcEnsLpD7SiTO1nipuUl2T6ZZGn5EsGR0oEPvEH0JRqEUGvrew2YqxfL09nii
	 TN24zBsJBJlouBWxBpubw+zirpN/XNF1pErv4gqMv7V9GG02fgCjprlWEQZuYkYdi+OAk
	 0YbnIQ4EAdmUA0hNj2UW651Gpuphp95o6Xn4CzWr3J/1isQgYbmLlwG5Okvjm2ySaL3Ng
	 zUnmY5+Hu1KU7+YFPDIfdFiH6ICbMcNc04w0AjX7ZvqhIR0Y5ZGEPj3x2SX+ZoEU7jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVjzmD9F;
	arc=none smtp.remote-ip=74.125.230.196
Received: from mail-qk2-f4.google.com (mail-qk2-f4.google.com [74.125.230.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D5B606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D5B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVjzmD9F
Received: by mail-qk2-f4.google.com with SMTP id d75a77b69052e-551d90addacso2795411cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531435; x=1798136235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
        b=RVjzmD9FbZ5FlyTrfM3uaMJUoScEhsvkIR+yx5T6UJQsWucxaPwK8YdSud/JpUs/HO
         j4vOCeNot5mA0J997K6KqGnc+yzoFhGw5FX7CQJ6f8S/HBC5cMpoGUTRPDyZebvjSkPJ
         HiPDDKt4pVxJiBb4gQzsrmjWiPllx1QdklnWqQWSoOxgtULRS/7PZHY19Td2txAeaQxL
         C7ntxDnKsndbTCJqFC1kgpd32GQNl0TiE7FbtGdY4xHgog1cpMgXVTzsyC3aScZQuUDx
         SwXrsmfxDQKORwe1kLEIQEZwIu8qdL9r3eSD72lNvANSSL4g2U5MWtzfjXJUHV7CKSVP
         79+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531435; x=1798136235;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ilzhr4IqZVWBEW1sJB/Azthdg6RiTAXloRVFRKeMI0=;
        b=XgWfC1uL1s0TFhjuD0x+IuLr7gp8Pnalo5Ue5Ck3eV5Bg3cagz1Xmi30L/OA4Z5OkI
         gB3QqF74edUiu5JNzDa6MBXVl4xB7A9+OdvG7r1DW9YU6JXc2o+e7uC1TEDseUoOJoWg
         GeAsId1Q9hYybOlONfw3aHwKJCcv3m8CZH4USK/p29nCImn3ubWJHamsTHBDSUXnMiZc
         BS6/b8MMZzdCQ7GSMXyE87JHd4lhDKGNQjK/lodNWAPcHrlflFQXbIInCbVcI7xssBWn
         H2p1aHSN/nTscFg+JKcROUw8lgkzcdvsyQvG/1Jpd/wse2/y3w2ogzJ0X+WPkQZ9cw4+
         veAQ==
X-Gm-Message-State: AB4q+uG+XuUNYNzIbzCZLoogBdE+E9dUiyQtBFvhlwT2I0jGND9LBNMx
	yiEXmiPrzm8S+eUqpmknPOta/AXJDbkyWmPQjNILz16AydpDXdMjg/YT/wWXQNO5aGY=
X-Gm-Gg: AZFdTZcVQHO0ro9wC47WOf4n17/+JrdPtw7d0DcLgSN9VrQgfkqEWcJN8DtIMUuI7l2
	UOG5KdpiQNM6go1kJmUWjbEjwfffRYSlCsXuNaDyPlPRqjzBRzipDp9av3Wh7V+CqKD0htj5V6Y
	SeG7HnBTHoHq6DMNvO0mKYH+HNf1aB/jkWWRpZ51DNGUmihbpRs9I0d6rtfFBdjjQJwWMCsmo5W
	IDq5SGuaRNcNCCG1ddd4HlT9dA7asHBSVz4FoEaHU/oJgnHZFnvLwcs22PtLjAC4JYsBbInGrzU
	nfzSf5uT96lQVfQLdBOAt1fvcGp7CZizjl3G4r+ibEBFF/BMq+kcaCi7qQcIqL3rqqkoDqNA8ca
	5H+eHw7nwLEyPsweqbfzbyOlxtkCw3yQCKLB9Ka7cEZT1l4bJgukWra3YfgteblGtP9JgR8ngzE
	VThid/zjY4VSv4TFNyXeVetuzgcAIHU/vYxHWRtfjNZcv9jx4u0zFuLhCJj0LlNEUQBVUzTEi3V
	o1IM9Kx7cZwEYp1g0x+n+x7z9URCgXIyx6/VdwckMKOgFOkq325zjiXReHAXhEdtetdUW4iQWYP
	uQKA++57xcLin8Zg3BQr6s7hOcL5sVKe/18KCNoAewLNidmI5X9x3ezlhSg9w2mdPH8lAzJDxOT
	dMRxU8ajZ/mWAY6zn0UiqKwqZV7TOJ+MCgHzKMmlxgDbonFd14g2FSeeaIQ==
X-Received: by 2002:ac8:5d52:0:b0:55d:b673:cbbb with SMTP id d75a77b69052e-56050aef1e9mr43390761cf.54.1797531434675;
        Thu, 17 Dec 2026 10:17:14 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e3fsm50199041cf.20.2026.12.17.10.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:14 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v1 01/36] bpf: Allow the atomic exchange instruction on kptr fields
Date: Thu, 17 Dec 2026 19:17:13 +0100
Message-ID: <20261217181713.4065116-3-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-275770@kernel.org>
References: <cover.1797527075.git.memxor@gmail.com> <0da9d8cf37b6a7b18b6836bfd5936ccefd08273c.1797527075.git.memxor@gmail.com> <sashiko-outbox-275770@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 6:29 PM CET, sashiko-bot wrote:
> [...]
> Should bpf_pad_note_acquire() disable hidden slots for non-call instructions
> like bpf_pad_note_release() does, or should check_atomic_rmw() reject mixing
> kptr and scalar accesses at the same instruction?

This is a real bug. With a plain u64 at the destination on one path and
a kptr field on another, the store after the instruction puts the u64 in
the hidden slot, and a landing pad passes it to the release kfunc. It
reproduces: with a non-canonical value in the u64, the kernel faults in
put_task_struct_rcu_user().

In v2 bpf_pad_note_acquire() gives the function no hidden slots when the
instruction that acquires is not a call, as it does for
bpf_map_lookup_elem(): the instruction acquires only where it accesses a
kptr field, but the store that fills the slot runs on every path. A new
test, task_kfunc_xchg_insn_kptr_or_u64, covers it.

> [...]
