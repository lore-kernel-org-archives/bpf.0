Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309587;
	b=RjW0xyIeEXwuO+zupv5PIF3PHTguGL+6vJDAx3O76Z53UAnMpsZla7+lFcVoxHhjSK+z
	 vNZ+D5P41ZQttvDg4xlPcgUEVjjiXvKSwJEoc1vS4W5Na9nIanzCK6pXX8ZNm9m3drIZm
	 vklvS5H+h4HK0bJ2xUlHMf132o6lH0x1I+Far91kJbWd1VSBwzhzRWOWEcHpTOkiTsbyA
	 tGM++I1QpWD8f5SCdvQM/mAUzURhwC3Fcj9VjQzZnL77KqmqR9IiFEDZXQuPFmshiCwoO
	 UYb/L9m+84Yj+HFVjqRksB1gMKkfX1DHfSjTzZN90YOtT+F3aIhEJuI1cfugel1hyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
	b=iu6H64sthahRwstRtbFuxRNeRJcOXKKk8feM0DKAD5gPxx5JpSHFq4bfCpEnG8qsfUne
	 N/M7mgCwrLGlnArLMfhdjnTxQRODIgYmYOLdFdPURrJ/vKmmokzjhBesXztcdH+t6Kr13
	 HHN70E25JfmvMttbf4jr0d2rB+HrcijFXOum8bJPalxXhLWIJC4a+33A/R+708u3EGkzE
	 cWKz1nHW8d2GDzSkJH0T+Z7fE8YS9UXrXyIdd8HOSd2QQFlMtnFsuojbBgi9upjT7Hn1n
	 5hTBflNupTKbQlzJ+XBkvkUKyWNxHV7UcGH6G57ONpvU8Q/Yebde9d+WARrx6AT7euA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5372606A324
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5372606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so248527b3a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309586; x=1797914386; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=YZNbFv9iYw+/fkt8x/VcTUn//O4rzyu2vOz93d094bqNgk4dRDzOp9w1HqS/GCAaZ+
         0lnkgRAse328GmsHz1ha7J31Ez3q3w3e4HBKofXXWbk42qgJhFOtE2ENqXCBE5/HlAx6
         J5esxfobBHUhn9kfhy2xIhwFYmU7w5otDbPJ12FTSd1x3XdhyGaqlgzhihRqJBIkEEfd
         Bf5RN+eK/z3LVChIeMvs4R8oQWUgh+o3N+aPAQcbHjjf2DOYJmQu2pwfJjSmhsJIDL7n
         qqbIqKilGEyKOY7giy0gq8Zrf8ajO97PfhQxHex+eUnViZBE+s/ZF0hLQYldPNLk5oTk
         fYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309586; x=1797914386;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=Xww4mhuFzkXwWfrDN9Qmv/8ogkocx/z188baErR9Plc1YHCSxX6OYKwOUIvwn7QlVO
         h4wkNHadYnuCKL804Ztld80fqB6GlWpbBREFj9oU97dZ/529tH42eY1z9ADB2DbsYWT7
         Fhpytl+xazfnxkRDdNikQXjnphVE7b45NpDMyZs3p+w6ZFJNApmMUkAFW9/bs6mj2n56
         1g2xL/PEoasrTjoZNzh15rBpL+06ojWrzAIzc5xalmHoIh8mr4iSeb9fHWNRnntHlOrc
         mJuyZICeq/NiNHH09L/Re26OTPvGrhoEhnnu9S4F1CDgfOfSCuRk2sdJMetAJUitGcx4
         EFGg==
X-Forwarded-Encrypted: i=1; AL+hErEn0sbhpCRpjPcbqqNcmPvx/rj53xN9X684GKY7o3W2yfiuHYvYI9Pxwx+svflJyzHO5eY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9rQmx8dQ03wxEAgDj6z5RWDGB6NAD0nZUHaynnAW9TW+0RWr5
	1ehUQ1UmtsReVEJccNIMBbS6h9qgH3l/XWHcg8nzBFP9Pz7ZhA9oJwO/
X-Gm-Gg: AZFdTZfFI1M8I8lm5Y9dDvMpzEiW3opCNkwIYZjyuIMxIf3oAFO9RrSuF1mv/vx6j8U
	4//ND5gJyv3p5m/cUjTWJg8uSw7TdrqxsdHhXAZrxOwdIWT85+IKqwumuDy4zT5XhlIGSrJ/Wa6
	sPHylmJ1zHwKWYEWrZrnrFy+VoIVU7JpGpVMAgmPZlshpRc/7rrVboqJ47jpQvkZhkwUp7KYWK4
	PNQ7oOipwjAHz9o45gGtf8EZOfSISNRhujTsP1J59wQOL+qtK/WZwGXW8ivid3BiJdf+S/nN5uZ
	dLtpMwQEAiCpUws6qUDFLH6nhErpUTOWtMNSWlBoGDb7l+X3MZh3MCpvxwkXMb88OjEVFknAMNN
	OT5AnJju+OGruoJcIWu+TCAOQkJbofej2MPQxlk3Q5iFvMhzfhro4sVgyqLeh6eNs7J4DROSc0X
	mg0fLn5jI/pe3LzYVdv/YjfUMvfuHjrPIvbo4IVdy2fqFr0TI+Y7UNzN1h1aC5Yvo2y91HbfJJr
	XvebAslIW3pLX+hEtpk6kTbOKlgornZWDdeKcvMImE2qHJ40/E9U17mwepI3gcCuE85Fq9tvGhy
	0qnUhnmtlXO1hLa/U6a11Vq+RsRbMrQFDlkFZ3SCdG9q8gE8mV5pYS4zC2y6rOryCGKdoJ5HOrs
	sTmtGP8h3Rp/UobEYFVi6SFWcMIeXK4QInfYGRl92pbkUOOljdHufSW5u
X-Received: by 2002:a05:6a00:2999:b0:8e3:dbd2:2b49 with SMTP id d2e1a72fcca58-8e9e6fe0192mr6212982b3a.8.1797309585779;
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm529718b3a.2.2026.12.14.20.39.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:39:45 +0000
Message-Id: <DNL12OTQJ15E.27VM0UHT4XN7X@gmail.com>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Uphold Justice" <justiceupholdyqm@gmail.com>,
 <linux-perf-users@vger.kernel.org>
In-Reply-To: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
References: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 08:17 PM Uphold Justice <justiceupholdyqm@gmail.com> wrote:
> Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.

Nack. This breaks existing progs.

pw-bot: cr
