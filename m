Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455706;
	b=d8hnrvwVgwfWHiaJT2C+1AaGGAa/D/mTEfZ5Zwt2/4uFHfmKAFk/pGEg99Nzfsh0ZMhv
	 oTirKRdlBJ/V5k1vPaUNTKQ8kC3oPCBgrdppBvGA5b2x8ynwFx42IveNZ5dqA7jSGQV6y
	 D7WzLz6Eo059B+rknHHfQTCBPbYUgk64Rk8e3hKZva227bOtK3f3GQpze+ihl3o+QAwZG
	 VCeSFlEykTPY1+zbvBZUT+o+R5rLDVc/96DU3kvfSafyue5uYuo0fy1o/e5cbJ/aEoRCc
	 t+lsyVx9huW9OcIlxzVvjcL6jIBD1sikE5kwFU0w2PnFmTDD+wVk2V00XcpkcMor8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
	b=h7ujP5a2VsaozcKMLdVqFGFKiXC5YYUT0FN5xnj3jpyCyMGfRM+KQs425slu1C7Rzzdl
	 wiPOoyWG3FNcYNJRBzVHShZshTBwXFZpB5gIVco2PD2nFS8rgz2qbzM6sY6DZ35qo51OG
	 JKK4yGxsYEYoyp2Diq3ii4nR1nfS62DAoJi6k7mcQdWteEqVcTSYNM0mkgWN8CSQsK29/
	 Z4kHWL/+f+GG/k+kU56SPik7T8bbrC3cJGIJq9KTONvn0K6ELSB7PI6tsNTXM0/ty6f46
	 4jFbUs4m6M51bsIMHlGOANcZycunoXSsbwJ435eqEjt83Tj5Mo2Y8BfKs4PDWt3uboQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP+2WxEq;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FD3606A332
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FD3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP+2WxEq
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso9247485ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455705; x=1797060505; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=NP+2WxEqP01FOeSmymZjI9gYc87TNfdD35ZdMp+0+a7wSICQYnvXqhwuxFEHv03Pgh
         w3A6AqURS+ZSMPrcaFujqZ7Qlfp4/8P+YMa+teaPzE08j5KH3zpJnhxfdBejWfAAhbjb
         PKIiqtVfaAKYSM/Hlv8mKmNQnQFg7UjehjfTrVVMkcojOQKeDbeZ7/wc5TBSF8j05Iio
         w/xjI+s9ftY8UB4t6P2EdzoesHaZHMuJz68jzW+gxDF8qMayIhRK2mKjOB8UVdUFOXKH
         9CWq5OxHYFlfPglc4h34Okpz0McKgtuYq5tTiIaMUH04SU19mQedFHmP8i/H/XILzLFU
         ZB0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455705; x=1797060505;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=eKLnQe8o6RfeJMIcDGy7Z3bPFu7u4gKCvQOpTAZaWNSvMWn/uzyZFd6Wy9a/soFyX8
         /GDbBhyPDirff4LD4rXKRR52sZRDYCmVQI1sf6AHU6kR2VekKVN9ak5+UF6UQdW7fkPC
         N854MKfrK3cJQ8NgdMPKSgLmDGm6ynVlfEpgWmoUkmArdjHxxty17orznMK94Lf6dGGH
         RV6zX/UG6A1PbPPZPm9vt7Sd2qgF2DqA+vfa4yUcR65T0jy4Mq2PrOUHH2oiS4R//+Ns
         NCAz7wP+HGkogtH5ciZJowCeiFju0qmPYi7ACrEUcSszfNVNB2Y3kWvIuqEBhLX0mJWi
         V0/g==
X-Gm-Message-State: AB4q+uFkpmqvOo/OiR3nkgQEme6PDKh8yQUU+B8wW54djckWEQjubaPn
	DM5f56E9AN9sQBzE1bvwEQuX/YOpuL28c4+CTA4wiePbnibHR3/Sga0PonCGlw==
X-Gm-Gg: AZFdTZfgSCkuH7AGi/gTAc7BmPEsLFXTx3KuPEllIV+PflvpkK9SbhCwaU0Zk/LXr8S
	FJ8wvj7JnNxL6R+3KXahUiKJQbckqiO+58TK++9ojbhF8h7wEREVtYHgojSVign6ckzEV3WjC6H
	RWtR1U5Npr7D1miIO+fNvKfmkIcr+n9CfgdN05hBAPJVZHDUXZODqKHwZv4z+umNo48Ppau5cB3
	/Ct8dz1XMK+9SOuCgyGCxV89XbyTh2bJ7eAzNrw50Vouhdr1ayrmlrDV8fXKR9ipkeg17im9ZKp
	39Etw2Vk9nBtpYkZl+RsR+HoQdCNmk5aD0YyeSul68LW4GISxZBCpyK/OW4h6Unu+BBITQHbKKp
	T7RgevFfN2pOwMcLsCtSrDwK1NAvx4giOWmZ85ZbOMRnkspq1WFCvjICt6TKJ149vfSA1nDEmak
	SbTHRgZAE1NxNMjjATElll8MpxB/BUBnE+hLjwG0cFHBGzza7uenQ5IMGq//h0c5/CUis5SfcZ1
	/OwXYaQJ5K0es6sR0mgIr47H0WkFPrXtEqZSKlo4l6RE5Wi9o5Me8QFK9BuBXTfJ9A6+BFwoB+h
	05KKEO8+Z/yvwK+v89o5EqMJ19V733TIlh5nfzIOp5HFwGgOuUKcuxoudtUKpbAhfTmt568idFZ
	9qUJDwyGZXkREHVt6leovbrIwHKYdo47YJg==
X-Received: by 2002:a17:903:3c65:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f1ba24e67fmr39667705ad.60.1796455705204;
        Fri, 04 Dec 2026 23:28:25 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm24240345ad.11.2026.12.04.23.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:28:24 -0800 (PST)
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
Date: Sat, 05 Dec 2026 07:28:24 +0000
Message-Id: <DNCMEDJNMXCD.WDPN1I2297KJ@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-mm@kvack.org>, "Lsf-pc" <lsf-pc-bounces@lists.linux-foundation.org>
Subject: Re: [Lsf-pc] [LSF/MM/BPF TOPIC] Intake rules for tool-found bug
 reports
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Akash Kumar" <meakash7902@gmail.com>,
 <lsf-pc@lists.linux-foundation.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
In-Reply-To: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>

On Sat Dec 5, 2026 at 7:22 AM UTC, Akash Kumar wrote:
> I ask for about 10 minutes of data, then discussion, in the BPF track
> and joint with FS and MM, since syzbot reports go to those lists too. I
> can post the script and tables to this thread.

If that's your way to get an invite to lsfmm then you got the opposite.
You're banned.
Don't send this slop anymore. pls.

