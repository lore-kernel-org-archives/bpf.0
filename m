Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226890;
	b=O47dv/OpvvMapBAwxq+xKIk4uEd4ksxPIO3uGDQm/TlF/HREYf8wvW5Xga9PyaPdQ5AC
	 mt0m069prWm95gCu+zV/kZYP1f0ByWsf6AI2N/olgWA89GKc8dLdwgD85ZCSViJ5uYaVv
	 xdZmi6gkQeEGOddJrTwqN5dHjueau5seL7RF2uRjUL7Ji/KntqjgVJ5/Zu35EStM3jeoW
	 sSjeyLkv+BXLWlDlWkzCOl41tU1lyBzAXdvMh04bLx3YOehzmznF+Dxkt8c9p+CAmT4pe
	 kv3Qw83cdjSgVHbifxCqWPLBnwCppgKRECSyExUs57Mlh795Lyz4sT9tDiwJK0Ogj1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
	b=rGO+x4Kxqu/GMWUuNjbFEgaNLWl0pbWYNsR0yoyovSsnvYZaxnJAGF849eO7p24LGdZv
	 ruMDnb/k0p6sdWbqi5XdWNDUKxhxIcRnpXVzzv+Tgd8YKw7BONb0oEaUILjo7RFIHqf/M
	 wVdCmbsVyz2yZ9cDvrLO2Ld28IgTmVfRqoQExIX2Z6v+judRxQ/rhjgLocV1DayWCtWV+
	 0Jw55WjBD8ch3y1jH9Xy23Jfk4PH/X17ull2oWJTImNDdsiQu1/6FATlmeQEvqYMKfyg4
	 chvvSsWJ6CoqPu5yJD7VGSkBIPV8omB1Y6IHP1v42BSqS5W81+GjoVU4YMzIXCVMjlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59744606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 05:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59744606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5209893c88.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:41:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226889; cv=none;
        d=google.com; s=arc-20260327;
        b=UQMn9Q0yWbyjo06huQOLAGYtv0YHMEBnzuxasuHGr8hiOLoA0rHLB9q4DvIO+qz5PN
         clzDxdpAan7pKy09JrRysTpn2BQqOAwTVZVL77lpafzSBqBd9E7qkMYExHHyeNCiQsfq
         u9lVgwQMKA5tOOUKOa1XpH4HhrZOAeSi5D43+N8cdKLXm5HBrrmQWgConF/0xEFYkBxe
         nDuQCEO2ktWw0RFzIJh+Jm0wZZLU00r/hQEweqOS9eBIF7/7N/jx8Ju5xELfXT1GmGRs
         /a2c1QmlB7fq0SzC5nGIMPIUlYpkj0A0zncpmpbVaBsrMWao49Ma89hmQknp789HvEzM
         k1zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        fh=t5LCa8xzsPIrQK4pQ/K1BxudC2EMY/y5MsklL9fznCU=;
        b=b1kFVqm7HxZrfeieGrBkPcWYtcHX4ubn8hU1extSr0L3rgN9/UWrbc0QieD9vmfSgq
         e+GEc8eXjbqDNOWTivrvFmuwa4ZNBEFutrjIJUKyZtw1pSvZIXV3JjApxpy5rdMW1VAH
         IVn0NNE2DVMEaKeCjQ9jEdbcXF9rI4sMEs2alvsyEC6JylOmor4Jqk++CyIbxc+xp+c4
         VqWsxcmF1eWe/3Fx0bniLzaVQXvDdw7ee0VNjIxf6CRfPNagH6mVWJgMCV6jZxPw/fBO
         gZOkChV06yzVX7aVJokkx1DBeTBIev7SmCDO49dUBExQt5CbaL/BSPGCamSbkQ0RlDYE
         gBXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226889; x=1797831689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=Kw8AtCu2/pIItlz8RbBBVtMh4puyvwFBROkoq1cm8tJX1j3NN4RUHT3v3uQ1tOTj9y
         Bk2nxj5sMZDc7vsp8nd+d9AgYn8S1OIbwOc5QfYEXs3zRTbm9NnOFZEytdBWgdsltH/f
         PU0ZxC0OfaPHWT5UQkD0F+caIHzx2tbVw9U5r+v4G4YT+j1U2tinsNjzxsMd9ZBxJovz
         QuwZ7hLgG2YftMA1bqkHrTv1JjsbsDVydXvbUb8SOEg6lpD6Mtb+0PP7FjMBEFeulz3o
         4B6429+GrCOKGCLXJln1s4uMxti15SgHKSZGuIQ80lPxOWjjOszrU11YW2rKK3bwHUgE
         +aEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226889; x=1797831689;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=hrQS0TJwqcar+YFWTrSHLx6VaKJnQMMYk4VdJDLkbOYxdcGQR3rvp1Kk5iedfIdsen
         NpsoMyt7u80fcLgbWmPi0DtT+8idIYJKXAeiwHNHzbbKU9tP7x2ozupAQ+d+9ddrBi57
         l+jK6dRPGsT5rLvLj6jQYgQwOu6EBQKYOXQkIb1llayXL+Ss4E7JSnylSa3fIUj/4VCk
         gXzxvRfe4TcG1i69ro5bSSkMCBw8SXZTUbRf8A2t10kMnej3Jhpd2lRPLuQ6TAqu6SyJ
         ZcP7dCM8H2U/ZEV161vdiuL+2qAqmfAtMMLcYALBykseyat5Y2yu1Cw0sHWEcVa9rTfj
         FW/A==
X-Forwarded-Encrypted: i=1; AL+hErHrj03tnPp44rG/J60cqlItOdA4DhjkF3mYFdCSGUMIZ+IA1NWudWKnf6Rhay3BCkza/aY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MYrzSMf9CiVMekDi7hZFR6JhdO7/MOiEZ1MUsBVu9BsvO6KHO
	wQ55YURUcTfYxPjHjv7HUzIIh8m8UQM6ZcAvt/zuxVFKPgFF60kXN9eE6UVsVPYcoRLoqNaUrvJ
	auK2Lef2T0DaY40i5XPJ1qZpEA5fcUvs=
X-Gm-Gg: AZFdTZeJELSbAt+08NhehSxiA8NPRUuf+Hh5aZjtPqbJBWz71d5qPKpDr85mnzNMJUd
	WIW0vxIV4rR9Fw58sDVjcxw4YWi9D+aI+3za1WxJE5w9+WwPa097reRLUHaK/6eWh2GiglxrNyb
	NtGwoIntMON138UWsyk9jOg4iU0OOIIt+JZ/q7xAP7TqjhzC/sNq5/Gio/U9joIfI67zMwgTJd7
	fSQdRXtfmCAPoQNOJ0BWWxKhpbudPHFz0wKf6qtMmNcRbMumK85Ao3AkEE73AWjzoqq6QwIAOfS
	kxe4I83HjNjNZ9zJCYRHrN4eEOKK2I+T1tbgUzj8VmuZcZFOSrBeMijUk9KoltbFaFQXUTKP4xi
	YcPOfcJ98AGIxoxcX1R0nEMd318ICqajmdRpk3ZCRsKxrJd4W5E5ZD8qAdgiDb+W6bn3T8iHVXV
	EEqFMHXdU=
X-Received: by 2002:a05:701b:4187:10b0:1b6:15cc:b7ef with SMTP id
 a92af1059eb24-1b62532c05amr4351287c88.25.1797226889449; Sun, 13 Dec 2026
 21:41:29 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:41:28 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:41:28 -0600
X-Gm-Features: Aa3M54qaEKuYCfDUa5eL-NKTLckA9ZOIjGekuop_ZnGeyKoslF0Z5Ax6iuydGr4
Message-ID: <CA+TLk-4W+GznSHwrKKRXvQ-U8rqax290BCoJ=Qa7WwuykbTvpA@mail.gmail.com>
Subject: perf/core: PERF_SAMPLE_RAW can overflow the 16-bit perf_event_header.size
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Content-Type: text/plain; charset="UTF-8"

Hi,

struct perf_event_header.size is a 16-bit field. perf_prepare_sample()
adds the PERF_SAMPLE_RAW payload size to it without checking the
remaining space, while PERF_SAMPLE_STACK_USER and PERF_SAMPLE_AUX
explicitly clamp to U16_MAX.

bpf_perf_event_output() passes an arbitrary size from the BPF program
to perf_prepare_sample(). The generic helper path has no
PERF_MAX_TRACE_SIZE check; tracepoint raw output does have that check
(8192), so the BPF helper bypasses it. The verifier bounds the size by
the referenced memory, which can exceed 64 KB.

Reproduced on Linux 5.15.0-198 x86_64, root with CAP_BPF/CAP_PERFMON:

1. BPF_MAP_TYPE_ARRAY with a 70,000-byte value.
2. PERF_TYPE_SOFTWARE/PERF_COUNT_SW_BPF_OUTPUT event with
   sample_type = PERF_SAMPLE_RAW.
3. Socket-filter program calls
   bpf_perf_event_output(ctx, perf_map, BPF_F_CURRENT_CPU,
                         map_value, 70000).
4. Loopback UDP packet triggers the filter.

Observed:

    raw_size=70000 data_head=4480 data_offset=4096
    header.type=9 header.misc=1 header.size=4480
    expected raw payload=70000; header.size is smaller

header.size=4480 is 8 + header_size + (70000 mod 65536), and
data_head=4480 shows that perf_output_begin() reserved only the
wrapped length while perf_output_sample() wrote the full 70,000-byte
payload. Userspace parsers then desync and may skip or corrupt
subsequent records.

The page-masked __output_copy() keeps the write inside the ring data
pages, so this is not a kernel out-of-bounds write. The trigger is
local and requires BPF/perf privileges; it is a correctness/DoS issue
for the BPF program's own consumer, not a remote or unprivileged
vulnerability.

Options:

A. In perf_prepare_sample(), clamp or drop oversized RAW samples the
   same way AUX is handled, and mark the record.
B. In bpf_perf_event_output(), reject size > PERF_MAX_TRACE_SIZE (or a
   dedicated PERF_MAX_RAW_SIZE that fits the 16-bit header budget).
   This restricts the existing BPF output API, so it needs discussion.
C. Add a final header->size <= U16_MAX check in perf_prepare_sample()
   as defense in depth.

I can test a patch on the 5.15 setup above. I used AI assistance to
identify this issue; the numbers above are from the runtime harness.
I am not subscribed to the lists, so please Cc me on replies.

Thanks,
Hanyang Zhou
