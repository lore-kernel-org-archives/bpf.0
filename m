Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620786;
	b=k1A/kQPTc3sA5BEMGvveCd2mU7vwI81doAa8BUQoTHucm0KnEbu6W15fZ9OwfGSdgXjZ
	 utGhZ1ZQyp3IO1/jbUX5NTdjPRIPK1atG6j9bXF/ZSspdHQqtGwu9SX+9zubKG9oFRi2d
	 n4paIQFHPcl8udH9lLio3Jy5851pRt8JsZ8QpEkz0FMaKztSvipXZyhcMx4e8MBhZ+hGC
	 5rCV3s/jCEz1Gx1+SvfJLc6cGbnGUj6pE7WsVWBy5Y0E82aMIimWoynHgxL+ogau2A/h2
	 Uv/EWbPzeVebuEGfeXh1mOl4IPsIJmNS4zHLzepxodmPqwDUWf7t9KlovKiPYrvyIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
	b=wRhtzQf2e5Avwb35zL1pSEhD9Ud4QfGqvJ8YtJ+rijTiI0glhpKfUMjBZRDEqu0HFyzy
	 gSWsOZMH7TuNOoaj9oTyClJX59B29D6Px+6FmfuVS82yiCUVQYR0/fGvA1woywr4LwZ3g
	 S4Z1S8KiNLOwVbfMUqAFtOd+ej/86Mx/kxXnPGTiTBb1k1a4aRwIflcsiFWJ1c246dLx0
	 7KSP3Zsm/f6+q1LCVrj9o7MVKlUDJD9GL2d6l4PIoYRtfeBkTqNjaPQvmv/KfPYfrY+f1
	 VeZWq2xBDaJdz4O5cbokHi9s/rmBNsELxsR97uqwvnarn8t//s4XCuXfTZABeWXCI4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eE69ggKL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD682606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD682606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=eE69ggKL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f01f296937so19867565ad.3
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797620785; x=1798225585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
        b=eE69ggKLZTAWxofcQTt/1Qb4j/rkcyWzPPOljhsbbwIg62o3QTVz+Ktvt7+Isxz35S
         48ZIw4UG1+O1B8994wCUIvDZjmso3xYdAwNVbuCtWZXjCz4gfF3DvYD2Gi8q+UeC7ZlU
         lAchaQ8Vklm/bUuwP1HhU8x59CH2vg7r/U4xwxXXJGij4eJ3sX6duaWmo/6Zwi6biRjP
         X5DUWGCGhqW6t3jj9ojz5P9Ku0CXw+bOMCdeA7nte6ibmNzqnUWgSBSBot/9Z3VZNoRR
         7JBgxDxt+RTL40Hx4xr8rsoPCVnx7YVRitZtn26UQ0rylOTZGdip3JiwmIUtwRkFPf2v
         Iq4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620785; x=1798225585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KNajXaLql/gmBspV3MgzPyvZbr5CRcKA9Cf+j7p/Fs=;
        b=LBabSFv4oRTeK9WoKq6OAqLOyxesP6uWrnbarOCRr0+VL6whqsqCVFS5dTTwIs0rj+
         8n7LNo5YntdZ+Ol/vlEGVczcsIEjy1JH6Y5mM570fygmjwDR3fTLn6LpyfVGslh9d5uR
         SH7WYMBlGodvqgFm28OFwYdKNzyQ0YCoFsuEEnyQLIF9xfQ/L+5A/K9W6lLUeNz74hi1
         Yf64s6ek/CczA+dSEErVxxK0aD5wRoz3Ob3mPHPzPXmzI1zv8Hp+MYpEzUWEAm+KIVwa
         KUcZynZtoLIK5ZtdFM7eu9ZLr/vTnlDTjQ50uzgQkd4y6gmBVwP5Ct1BPNhwFgJHcNzi
         pYgw==
X-Forwarded-Encrypted: i=1; AL+hErHLSFfoXgyYsgfjPfdUACejFsai9NCQIYHuTEz03DPN1GUz0ovmhvSXIfIdKUL/7CW9GM4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw7o58qAWy3LhvocX3aR74C9v9ssDI58R4QF4ewNDfz12+bj1K
	d+9l5d4enr7u0RoNdbDu13APAkxr5QvIMQgtl2cY0YLEcVpCgVrVD9i9D+TnxJj34uM=
X-Gm-Gg: AZFdTZe5U2IacKpw/RPRmpnU1y89eQh1IzfxNYoEtDfkNbBZyvRhZsbwggE3sYwDEOc
	f10mpr0FWHdCjlZ5zKIQ9KIrpA3fQUgUyH7J9Aw4jJ/D9VRYD1hRcastTHrLDHewP+r0WcEajSo
	VBijPmA+f3hulgAM59g1VhemI42vRr+QdrI3mIVqHq3HA6KrTAFivjSg672DoRwyYq0r2lobXeD
	cT+qD3YQwpihbdcoEoV3/Z0TojC/v/9Ln5umRPFg7Hgg4QZCrP38COBUm2t7v+eSoudsfmWzOOr
	nB56nFRQHyXJGqbl/F9VXrsKnqdmK2Y/SrCx9jqDzoNOHx86tLcnEUpmC+TApj9BKEf09x/84cX
	c0XAEdHBibxdN6L9Q4Ly9pd2iw5ji2wa3oAPDst2xQxLwAFT4c9ZCjHKuh5oBu4zxmweeLVzUl4
	ZVL/qTgL3O0M6wOoJqIfofNewdIB0SIWW4PAYOeeaI2mr74uilj+liOAHAaXui2PkLJJS5PiIrK
	uo8EC/8Q+8NKi7xoTnonN7eDr4hUkT8IfVDjFOI31cj0RT8KsSNpRqN0KMdKWrY5OuTp7/9q33F
	66ZvbIEGbptDS55Ot2W+f/YuwoRi7JFal3K53mmGlugXR8YBskXPUMt4brkyMvG1x+ZLokJ71DB
	Ac/qrDQI3PFaqFg==
X-Received: by 2002:a17:903:1848:b0:2f0:340d:ddb1 with SMTP id d9443c01a7336-2f56b51cdaemr27702945ad.13.1797620785026;
        Fri, 18 Dec 2026 11:06:25 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28061565ad.22.2026.12.18.11.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:06:24 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: fourier.thomas@gmail.com
Cc: aleksander.lobakin@intel.com,
	andrew+netdev@lunn.ch,
	anthony.l.nguyen@intel.com,
	ast@kernel.org,
	bpf@vger.kernel.org,
	daniel@iogearbox.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	hawk@kernel.org,
	intel-wired-lan@lists.osuosl.org,
	jacob.e.keller@intel.com,
	john.fastabend@gmail.com,
	kuba@kernel.org,
	maciej.fijalkowski@intel.com,
	michal.kubiak@intel.com,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	przemyslaw.kitszel@intel.com,
	sdf@fomichev.me
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 12:06:17 -0700
Message-ID: <20261218190616.53408-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 18 Dec 2026 11:29:16 +0100, Thomas Fourier wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().

Confirmed: fixes mapping leaks on an E810 with 9014-byte frames through a
devmap.

Tested-by: Graeme Smecher <gsmecher@t0.technology>
